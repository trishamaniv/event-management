/*
  # Event Management System Schema

  ## Overview
  This migration creates the core schema for an event management platform with categories,
  events, and team information.

  ## New Tables

  ### 1. categories
  Stores event categories (birthdays, weddings, etc.)
  - `id` (uuid, primary key)
  - `name` (text) - Category name
  - `description` (text) - Category description
  - `icon` (text) - Icon identifier for UI
  - `created_at` (timestamptz)

  ### 2. events
  Stores individual events with detailed information
  - `id` (uuid, primary key)
  - `category_id` (uuid, foreign key) - Links to categories
  - `title` (text) - Event title
  - `description` (text) - Event description
  - `requirements` (text) - Event requirements
  - `min_people` (integer) - Minimum number of people
  - `max_people` (integer) - Maximum number of people
  - `min_cost` (decimal) - Minimum cost estimate
  - `max_cost` (decimal) - Maximum cost estimate
  - `image_url` (text) - Event image URL
  - `created_at` (timestamptz)

  ### 3. team_members
  Stores information about team members
  - `id` (uuid, primary key)
  - `name` (text) - Team member name
  - `role` (text) - Team member role/position
  - `bio` (text) - Biography
  - `image_url` (text) - Profile image URL
  - `display_order` (integer) - Order to display team members
  - `created_at` (timestamptz)

  ## Security
  - Enable RLS on all tables
  - Public read access for categories, events, and team_members
  - Only authenticated users can view events (to enforce login)
*/

-- Create categories table
CREATE TABLE IF NOT EXISTS categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  description text NOT NULL,
  icon text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- Create events table
CREATE TABLE IF NOT EXISTS events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id uuid REFERENCES categories(id) ON DELETE CASCADE,
  title text NOT NULL,
  description text NOT NULL,
  requirements text NOT NULL DEFAULT '',
  min_people integer NOT NULL DEFAULT 10,
  max_people integer NOT NULL DEFAULT 100,
  min_cost decimal(10,2) NOT NULL DEFAULT 0,
  max_cost decimal(10,2) NOT NULL DEFAULT 10000,
  image_url text DEFAULT '',
  created_at timestamptz DEFAULT now()
);

-- Create team_members table
CREATE TABLE IF NOT EXISTS team_members (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  role text NOT NULL,
  bio text NOT NULL DEFAULT '',
  image_url text DEFAULT '',
  display_order integer NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

-- Enable RLS
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
ALTER TABLE team_members ENABLE ROW LEVEL SECURITY;

-- RLS Policies for categories (public read for browsing, but enforce auth for details)
CREATE POLICY "Anyone can view categories"
  ON categories FOR SELECT
  USING (true);

-- RLS Policies for events (require authentication to view)
CREATE POLICY "Authenticated users can view events"
  ON events FOR SELECT
  TO authenticated
  USING (true);

-- RLS Policies for team_members (public read)
CREATE POLICY "Anyone can view team members"
  ON team_members FOR SELECT
  USING (true);

-- Insert sample categories
INSERT INTO categories (name, description, icon) VALUES
  ('Birthday Parties', 'Celebrate special birthdays with amazing party planning and decorations', 'cake'),
  ('Weddings', 'Make your special day unforgettable with our comprehensive wedding planning services', 'heart'),
  ('Corporate Events', 'Professional event management for conferences, seminars, and corporate gatherings', 'briefcase'),
  ('Baby Showers', 'Celebrate the arrival of a new baby with beautifully planned baby shower events', 'baby'),
  ('Anniversary Celebrations', 'Commemorate your special milestones with elegant anniversary events', 'gift')
ON CONFLICT DO NOTHING;

-- Insert sample events
INSERT INTO events (category_id, title, description, requirements, min_people, max_people, min_cost, max_cost, image_url)
SELECT 
  c.id,
  'Kids Birthday Bash',
  'A fun-filled birthday party experience for children with games, entertainment, and themed decorations.',
  'Venue with indoor/outdoor space, Power outlets for equipment, Tables and chairs, Access 2 hours before event',
  15,
  50,
  500.00,
  2000.00,
  'https://images.pexels.com/photos/1729797/pexels-photo-1729797.jpeg'
FROM categories c WHERE c.name = 'Birthday Parties'
ON CONFLICT DO NOTHING;

INSERT INTO events (category_id, title, description, requirements, min_people, max_people, min_cost, max_cost, image_url)
SELECT 
  c.id,
  'Adult Birthday Celebration',
  'Sophisticated birthday celebration with catering, entertainment, and elegant décor for adults.',
  'Licensed venue for alcohol service, Sound system, Adequate parking, Kitchen facilities for catering',
  20,
  100,
  1000.00,
  5000.00,
  'https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg'
FROM categories c WHERE c.name = 'Birthday Parties'
ON CONFLICT DO NOTHING;

INSERT INTO events (category_id, title, description, requirements, min_people, max_people, min_cost, max_cost, image_url)
SELECT 
  c.id,
  'Garden Wedding',
  'Beautiful outdoor wedding ceremony and reception in a picturesque garden setting.',
  'Outdoor venue with backup indoor option, Permits for outdoor events, Power supply, Restroom facilities, Parking for guests',
  50,
  200,
  5000.00,
  25000.00,
  'https://images.pexels.com/photos/265722/pexels-photo-265722.jpeg'
FROM categories c WHERE c.name = 'Weddings'
ON CONFLICT DO NOTHING;

INSERT INTO events (category_id, title, description, requirements, min_people, max_people, min_cost, max_cost, image_url)
SELECT 
  c.id,
  'Luxury Ballroom Wedding',
  'Elegant indoor wedding with premium catering, professional photography, and exquisite decorations.',
  'Ballroom or banquet hall, Professional catering kitchen, Stage area for ceremony, Dance floor, Coat check area',
  75,
  300,
  15000.00,
  50000.00,
  'https://images.pexels.com/photos/169198/pexels-photo-169198.jpeg'
FROM categories c WHERE c.name = 'Weddings'
ON CONFLICT DO NOTHING;

INSERT INTO events (category_id, title, description, requirements, min_people, max_people, min_cost, max_cost, image_url)
SELECT 
  c.id,
  'Corporate Conference',
  'Professional conference setup with AV equipment, catering, and networking spaces.',
  'Conference facilities with breakout rooms, High-speed internet, AV equipment, Registration area, Catering facilities',
  30,
  500,
  3000.00,
  20000.00,
  'https://images.pexels.com/photos/2774556/pexels-photo-2774556.jpeg'
FROM categories c WHERE c.name = 'Corporate Events'
ON CONFLICT DO NOTHING;

-- Insert sample team members
INSERT INTO team_members (name, role, bio, image_url, display_order) VALUES
  ('Sarah Johnson', 'Founder & CEO', 'With over 15 years of experience in event management, Sarah founded our company to bring exceptional experiences to every celebration.', 'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg', 1),
  ('Michael Chen', 'Lead Event Planner', 'Michael specializes in corporate events and weddings, ensuring every detail is perfect for our clients.', 'https://images.pexels.com/photos/2182970/pexels-photo-2182970.jpeg', 2),
  ('Emily Rodriguez', 'Creative Director', 'Emily brings creativity and innovation to every event, designing unique themes and unforgettable experiences.', 'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg', 3),
  ('David Thompson', 'Operations Manager', 'David ensures smooth execution of all events with his attention to detail and organizational expertise.', 'https://images.pexels.com/photos/1222271/pexels-photo-1222271.jpeg', 4)
ON CONFLICT DO NOTHING;