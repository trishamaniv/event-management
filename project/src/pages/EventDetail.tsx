import { useEffect, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import { supabase } from '../lib/supabase';
import type { Event } from '../lib/types';
import { ArrowLeft, Users, DollarSign, CheckCircle } from 'lucide-react';

export function EventDetail() {
  const { eventId } = useParams<{ eventId: string }>();
  const [event, setEvent] = useState<Event | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function fetchEvent() {
      if (!eventId) return;

      const { data, error } = await supabase
        .from('events')
        .select('*')
        .eq('id', eventId)
        .maybeSingle();

      if (!error && data) {
        setEvent(data);
      }
      setLoading(false);
    }

    fetchEvent();
  }, [eventId]);

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="text-center">
          <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
          <p className="mt-4 text-gray-600">Loading event details...</p>
        </div>
      </div>
    );
  }

  if (!event) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="text-center">
          <p className="text-xl text-gray-600">Event not found</p>
          <Link to="/events" className="text-blue-600 hover:text-blue-700 mt-4 inline-block">
            Back to events
          </Link>
        </div>
      </div>
    );
  }

  const requirements = event.requirements.split('\n').filter(r => r.trim());

  return (
    <div className="min-h-screen bg-gray-50 py-16">
      <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
        <Link
          to={`/events/category/${event.category_id}`}
          className="inline-flex items-center space-x-2 text-blue-600 hover:text-blue-700 mb-8"
        >
          <ArrowLeft className="h-5 w-5" />
          <span>Back to Category</span>
        </Link>

        <div className="bg-white rounded-2xl shadow-xl overflow-hidden">
          <div className="aspect-w-16 aspect-h-9 bg-gray-200">
            <img
              src={event.image_url || 'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg'}
              alt={event.title}
              className="w-full h-96 object-cover"
            />
          </div>

          <div className="p-8 md:p-12">
            <h1 className="text-4xl md:text-5xl font-bold text-gray-900 mb-6">
              {event.title}
            </h1>

            <p className="text-xl text-gray-700 mb-8 leading-relaxed">
              {event.description}
            </p>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-8 mb-8">
              <div className="bg-blue-50 rounded-xl p-6">
                <div className="flex items-center space-x-3 mb-4">
                  <Users className="h-8 w-8 text-blue-600" />
                  <h3 className="text-xl font-semibold text-gray-900">Guest Capacity</h3>
                </div>
                <p className="text-3xl font-bold text-blue-600">
                  {event.min_people} - {event.max_people}
                </p>
                <p className="text-gray-600 mt-2">guests</p>
              </div>

              <div className="bg-green-50 rounded-xl p-6">
                <div className="flex items-center space-x-3 mb-4">
                  <DollarSign className="h-8 w-8 text-green-600" />
                  <h3 className="text-xl font-semibold text-gray-900">Estimated Cost</h3>
                </div>
                <p className="text-3xl font-bold text-green-600">
                  ${event.min_cost.toLocaleString()} - ${event.max_cost.toLocaleString()}
                </p>
                <p className="text-gray-600 mt-2">budget range</p>
              </div>
            </div>

            {requirements.length > 0 && (
              <div className="border-t border-gray-200 pt-8">
                <h3 className="text-2xl font-bold text-gray-900 mb-6">Event Requirements</h3>
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  {requirements.map((req, index) => (
                    <div key={index} className="flex items-start space-x-3">
                      <CheckCircle className="h-6 w-6 text-green-500 mt-0.5 flex-shrink-0" />
                      <p className="text-gray-700">{req.replace(/^[-*]\s*/, '')}</p>
                    </div>
                  ))}
                </div>
              </div>
            )}

            <div className="border-t border-gray-200 pt-8 mt-8">
              <div className="bg-blue-600 text-white rounded-xl p-8 text-center">
                <h3 className="text-2xl font-bold mb-4">Ready to Book This Event?</h3>
                <p className="text-blue-100 mb-6 text-lg">
                  Contact us today to discuss your event details and get a personalized quote
                </p>
                <div className="flex flex-col sm:flex-row justify-center gap-4">
                  <a
                    href="mailto:info@eventpro.com"
                    className="bg-white text-blue-600 px-8 py-3 rounded-lg font-semibold hover:bg-gray-100 transition-colors"
                  >
                    Email Us
                  </a>
                  <a
                    href="tel:+15551234567"
                    className="bg-blue-700 text-white px-8 py-3 rounded-lg font-semibold hover:bg-blue-800 transition-colors"
                  >
                    Call Now
                  </a>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
