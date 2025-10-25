/*
  # CookEasy Database Schema

  ## Overview
  Creates the complete database structure for CookEasy, a recipe management application.

  ## New Tables
  
  ### 1. `recipes`
  Main table storing all recipe information:
  - `id` (uuid, primary key) - Unique identifier
  - `title` (text) - Recipe name
  - `description` (text) - Brief description
  - `difficulty` (text) - Easy, Medium, Hard
  - `prep_time` (integer) - Preparation time in minutes
  - `cook_time` (integer) - Cooking time in minutes
  - `servings` (integer) - Number of servings
  - `dish_type` (text) - Appetizer, Main Course, Dessert, etc.
  - `image_url` (text) - Recipe photo URL
  - `instructions` (text) - Step-by-step cooking instructions
  - `created_at` (timestamptz) - Creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 2. `ingredients`
  Catalog of all available ingredients:
  - `id` (uuid, primary key) - Unique identifier
  - `name` (text, unique) - Ingredient name
  - `category` (text) - Vegetables, Meats, Dairy, etc.
  - `created_at` (timestamptz) - Creation timestamp

  ### 3. `recipe_ingredients`
  Junction table linking recipes to ingredients with quantities:
  - `id` (uuid, primary key) - Unique identifier
  - `recipe_id` (uuid, foreign key) - References recipes
  - `ingredient_id` (uuid, foreign key) - References ingredients
  - `quantity` (text) - Amount needed (e.g., "2 cups", "100g")
  - `created_at` (timestamptz) - Creation timestamp

  ## Security
  
  ### Row Level Security (RLS)
  - All tables have RLS enabled
  - Public read access for all recipe data (anyone can view)
  - No authentication required for browsing recipes
  - Future: Can add authenticated user policies for creating/editing recipes

  ## Indexes
  - Index on recipes.difficulty for filtering
  - Index on recipes.dish_type for filtering
  - Index on recipes.prep_time for sorting
  - Index on ingredients.name for searching
  - Composite index on recipe_ingredients for joins

  ## Notes
  1. All times are stored in minutes for consistency
  2. Difficulty values should be: 'Easy', 'Medium', 'Hard'
  3. Dish types include: 'Appetizer', 'Main Course', 'Dessert', 'Snack', 'Beverage'
  4. Ingredient categories: 'Vegetables', 'Fruits', 'Meats', 'Seafood', 'Dairy', 'Grains', 'Spices', 'Other'
*/

-- Create recipes table
CREATE TABLE IF NOT EXISTS recipes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text DEFAULT '',
  difficulty text NOT NULL CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
  prep_time integer NOT NULL CHECK (prep_time >= 0),
  cook_time integer NOT NULL CHECK (cook_time >= 0),
  servings integer NOT NULL CHECK (servings > 0),
  dish_type text NOT NULL,
  image_url text DEFAULT '',
  instructions text NOT NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create ingredients table
CREATE TABLE IF NOT EXISTS ingredients (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text UNIQUE NOT NULL,
  category text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- Create recipe_ingredients junction table
CREATE TABLE IF NOT EXISTS recipe_ingredients (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  recipe_id uuid NOT NULL REFERENCES recipes(id) ON DELETE CASCADE,
  ingredient_id uuid NOT NULL REFERENCES ingredients(id) ON DELETE CASCADE,
  quantity text NOT NULL,
  created_at timestamptz DEFAULT now(),
  UNIQUE(recipe_id, ingredient_id)
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_recipes_difficulty ON recipes(difficulty);
CREATE INDEX IF NOT EXISTS idx_recipes_dish_type ON recipes(dish_type);
CREATE INDEX IF NOT EXISTS idx_recipes_prep_time ON recipes(prep_time);
CREATE INDEX IF NOT EXISTS idx_recipes_cook_time ON recipes(cook_time);
CREATE INDEX IF NOT EXISTS idx_ingredients_name ON ingredients(name);
CREATE INDEX IF NOT EXISTS idx_ingredients_category ON ingredients(category);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_recipe ON recipe_ingredients(recipe_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_ingredient ON recipe_ingredients(ingredient_id);

-- Enable Row Level Security
ALTER TABLE recipes ENABLE ROW LEVEL SECURITY;
ALTER TABLE ingredients ENABLE ROW LEVEL SECURITY;
ALTER TABLE recipe_ingredients ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access (anyone can view recipes)
CREATE POLICY "Anyone can view recipes"
  ON recipes FOR SELECT
  USING (true);

CREATE POLICY "Anyone can view ingredients"
  ON ingredients FOR SELECT
  USING (true);

CREATE POLICY "Anyone can view recipe ingredients"
  ON recipe_ingredients FOR SELECT
  USING (true);

-- Policies for creating/updating recipes (currently open, can be restricted later)
CREATE POLICY "Anyone can create recipes"
  ON recipes FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Anyone can update recipes"
  ON recipes FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Anyone can delete recipes"
  ON recipes FOR DELETE
  USING (true);

CREATE POLICY "Anyone can create ingredients"
  ON ingredients FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Anyone can update ingredients"
  ON ingredients FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Anyone can delete ingredients"
  ON ingredients FOR DELETE
  USING (true);

CREATE POLICY "Anyone can create recipe ingredients"
  ON recipe_ingredients FOR INSERT
  WITH CHECK (true);

CREATE POLICY "Anyone can update recipe ingredients"
  ON recipe_ingredients FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Anyone can delete recipe ingredients"
  ON recipe_ingredients FOR DELETE
  USING (true);

-- Insert sample ingredients
INSERT INTO ingredients (name, category) VALUES
  ('Tomato', 'Vegetables'),
  ('Onion', 'Vegetables'),
  ('Garlic', 'Vegetables'),
  ('Olive Oil', 'Other'),
  ('Salt', 'Spices'),
  ('Black Pepper', 'Spices'),
  ('Chicken Breast', 'Meats'),
  ('Pasta', 'Grains'),
  ('Mozzarella', 'Dairy'),
  ('Basil', 'Spices'),
  ('Eggs', 'Dairy'),
  ('Flour', 'Grains'),
  ('Sugar', 'Other'),
  ('Butter', 'Dairy'),
  ('Milk', 'Dairy')
ON CONFLICT (name) DO NOTHING;

-- Insert sample recipes
DO $$
DECLARE
  recipe_id_1 uuid;
  recipe_id_2 uuid;
  recipe_id_3 uuid;
BEGIN
  -- Recipe 1: Classic Pasta
  INSERT INTO recipes (title, description, difficulty, prep_time, cook_time, servings, dish_type, image_url, instructions)
  VALUES (
    'Classic Tomato Pasta',
    'A simple and delicious Italian pasta dish with fresh tomato sauce',
    'Easy',
    10,
    20,
    4,
    'Main Course',
    'https://images.pexels.com/photos/1279330/pexels-photo-1279330.jpeg',
    '1. Boil water and cook pasta according to package instructions.
2. Heat olive oil in a pan and sauté minced garlic until fragrant.
3. Add diced tomatoes and cook for 10 minutes.
4. Season with salt, pepper, and fresh basil.
5. Drain pasta and toss with the sauce.
6. Serve hot with grated mozzarella on top.'
  )
  RETURNING id INTO recipe_id_1;

  -- Add ingredients for Recipe 1
  INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity)
  SELECT recipe_id_1, id, quantity FROM (
    VALUES
      ((SELECT id FROM ingredients WHERE name = 'Pasta'), '400g'),
      ((SELECT id FROM ingredients WHERE name = 'Tomato'), '4 large'),
      ((SELECT id FROM ingredients WHERE name = 'Garlic'), '3 cloves'),
      ((SELECT id FROM ingredients WHERE name = 'Olive Oil'), '3 tbsp'),
      ((SELECT id FROM ingredients WHERE name = 'Salt'), '1 tsp'),
      ((SELECT id FROM ingredients WHERE name = 'Black Pepper'), '1/2 tsp'),
      ((SELECT id FROM ingredients WHERE name = 'Basil'), '1/4 cup fresh'),
      ((SELECT id FROM ingredients WHERE name = 'Mozzarella'), '100g')
  ) AS t(id, quantity);

  -- Recipe 2: Grilled Chicken
  INSERT INTO recipes (title, description, difficulty, prep_time, cook_time, servings, dish_type, image_url, instructions)
  VALUES (
    'Herb Grilled Chicken',
    'Juicy grilled chicken breasts with aromatic herbs',
    'Medium',
    15,
    25,
    4,
    'Main Course',
    'https://images.pexels.com/photos/2338407/pexels-photo-2338407.jpeg',
    '1. Marinate chicken breasts with olive oil, garlic, salt, pepper, and basil for 15 minutes.
2. Preheat grill to medium-high heat.
3. Grill chicken for 10-12 minutes per side until fully cooked.
4. Let rest for 5 minutes before serving.
5. Garnish with fresh herbs and serve with your favorite sides.'
  )
  RETURNING id INTO recipe_id_2;

  -- Add ingredients for Recipe 2
  INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity)
  SELECT recipe_id_2, id, quantity FROM (
    VALUES
      ((SELECT id FROM ingredients WHERE name = 'Chicken Breast'), '4 pieces'),
      ((SELECT id FROM ingredients WHERE name = 'Garlic'), '4 cloves'),
      ((SELECT id FROM ingredients WHERE name = 'Olive Oil'), '4 tbsp'),
      ((SELECT id FROM ingredients WHERE name = 'Salt'), '1 tsp'),
      ((SELECT id FROM ingredients WHERE name = 'Black Pepper'), '1 tsp'),
      ((SELECT id FROM ingredients WHERE name = 'Basil'), '2 tbsp dried')
  ) AS t(id, quantity);

  -- Recipe 3: Simple Pancakes
  INSERT INTO recipes (title, description, difficulty, prep_time, cook_time, servings, dish_type, image_url, instructions)
  VALUES (
    'Fluffy Pancakes',
    'Classic breakfast pancakes that are light and fluffy',
    'Easy',
    5,
    15,
    4,
    'Dessert',
    'https://images.pexels.com/photos/376464/pexels-photo-376464.jpeg',
    '1. Mix flour, sugar, and salt in a large bowl.
2. In another bowl, whisk eggs, milk, and melted butter.
3. Combine wet and dry ingredients until just mixed (lumps are okay).
4. Heat a non-stick pan over medium heat.
5. Pour 1/4 cup batter for each pancake.
6. Cook until bubbles form, then flip and cook until golden.
7. Serve warm with your favorite toppings.'
  )
  RETURNING id INTO recipe_id_3;

  -- Add ingredients for Recipe 3
  INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity)
  SELECT recipe_id_3, id, quantity FROM (
    VALUES
      ((SELECT id FROM ingredients WHERE name = 'Flour'), '2 cups'),
      ((SELECT id FROM ingredients WHERE name = 'Sugar'), '2 tbsp'),
      ((SELECT id FROM ingredients WHERE name = 'Salt'), '1/2 tsp'),
      ((SELECT id FROM ingredients WHERE name = 'Eggs'), '2 large'),
      ((SELECT id FROM ingredients WHERE name = 'Milk'), '1 3/4 cups'),
      ((SELECT id FROM ingredients WHERE name = 'Butter'), '4 tbsp melted')
  ) AS t(id, quantity);
END $$;