export interface Database {
  public: {
    Tables: {
      categories: {
        Row: {
          id: string;
          name: string;
          description: string;
          icon: string;
          created_at: string;
        };
        Insert: Omit<Database['public']['Tables']['categories']['Row'], 'id' | 'created_at'>;
        Update: Partial<Database['public']['Tables']['categories']['Insert']>;
      };
      events: {
        Row: {
          id: string;
          category_id: string;
          title: string;
          description: string;
          requirements: string;
          min_people: number;
          max_people: number;
          min_cost: number;
          max_cost: number;
          image_url: string;
          created_at: string;
        };
        Insert: Omit<Database['public']['Tables']['events']['Row'], 'id' | 'created_at'>;
        Update: Partial<Database['public']['Tables']['events']['Insert']>;
      };
      team_members: {
        Row: {
          id: string;
          name: string;
          role: string;
          bio: string;
          image_url: string;
          display_order: number;
          created_at: string;
        };
        Insert: Omit<Database['public']['Tables']['team_members']['Row'], 'id' | 'created_at'>;
        Update: Partial<Database['public']['Tables']['team_members']['Insert']>;
      };
    };
  };
}

export type Category = Database['public']['Tables']['categories']['Row'];
export type Event = Database['public']['Tables']['events']['Row'];
export type TeamMember = Database['public']['Tables']['team_members']['Row'];
