export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      recipes: {
        Row: {
          id: string
          title: string
          description: string
          difficulty: 'Easy' | 'Medium' | 'Hard'
          prep_time: number
          cook_time: number
          servings: number
          dish_type: string
          image_url: string
          instructions: string
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          title: string
          description?: string
          difficulty: 'Easy' | 'Medium' | 'Hard'
          prep_time: number
          cook_time: number
          servings: number
          dish_type: string
          image_url?: string
          instructions: string
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          title?: string
          description?: string
          difficulty?: 'Easy' | 'Medium' | 'Hard'
          prep_time?: number
          cook_time?: number
          servings?: number
          dish_type?: string
          image_url?: string
          instructions?: string
          created_at?: string
          updated_at?: string
        }
      }
      ingredients: {
        Row: {
          id: string
          name: string
          category: string
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          category: string
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          category?: string
          created_at?: string
        }
      }
      recipe_ingredients: {
        Row: {
          id: string
          recipe_id: string
          ingredient_id: string
          quantity: string
          created_at: string
        }
        Insert: {
          id?: string
          recipe_id: string
          ingredient_id: string
          quantity: string
          created_at?: string
        }
        Update: {
          id?: string
          recipe_id?: string
          ingredient_id?: string
          quantity?: string
          created_at?: string
        }
      }
    }
  }
}

export type Recipe = Database['public']['Tables']['recipes']['Row']
export type Ingredient = Database['public']['Tables']['ingredients']['Row']
export type RecipeIngredient = Database['public']['Tables']['recipe_ingredients']['Row']

export interface RecipeWithIngredients extends Recipe {
  recipe_ingredients: (RecipeIngredient & {
    ingredients: Ingredient
  })[]
}
