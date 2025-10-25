import { X, Clock, Users, ChefHat, UtensilsCrossed } from 'lucide-react';
import type { RecipeWithIngredients } from '../lib/database.types';

interface RecipeModalProps {
  recipe: RecipeWithIngredients | null;
  onClose: () => void;
}

export function RecipeModal({ recipe, onClose }: RecipeModalProps) {
  if (!recipe) return null;

  const totalTime = recipe.prep_time + recipe.cook_time;

  const difficultyColors = {
    Easy: 'bg-green-100 text-green-800',
    Medium: 'bg-yellow-100 text-yellow-800',
    Hard: 'bg-red-100 text-red-800'
  };

  return (
    <div
      className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center p-4 backdrop-blur-sm"
      onClick={onClose}
    >
      <div
        className="bg-white rounded-2xl max-w-4xl w-full max-h-[90vh] overflow-y-auto shadow-2xl"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="relative h-80">
          <img
            src={recipe.image_url || 'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg'}
            alt={recipe.title}
            className="w-full h-full object-cover"
          />
          <button
            onClick={onClose}
            className="absolute top-4 right-4 bg-white rounded-full p-2 shadow-lg hover:bg-gray-100 transition-colors"
          >
            <X className="w-6 h-6" />
          </button>
          <div className="absolute bottom-4 left-4">
            <span className={`px-4 py-2 rounded-full text-sm font-semibold ${difficultyColors[recipe.difficulty]}`}>
              {recipe.difficulty}
            </span>
          </div>
        </div>

        <div className="p-8">
          <h2 className="text-4xl font-bold text-gray-900 mb-3">{recipe.title}</h2>
          <p className="text-gray-600 text-lg mb-6">{recipe.description}</p>

          <div className="flex flex-wrap gap-6 mb-8 pb-6 border-b border-gray-200">
            <div className="flex items-center gap-2 text-gray-700">
              <Clock className="w-5 h-5 text-orange-500" />
              <div>
                <div className="text-sm text-gray-500">Tiempo total</div>
                <div className="font-semibold">{totalTime} minutos</div>
              </div>
            </div>
            <div className="flex items-center gap-2 text-gray-700">
              <Users className="w-5 h-5 text-orange-500" />
              <div>
                <div className="text-sm text-gray-500">Porciones</div>
                <div className="font-semibold">{recipe.servings} personas</div>
              </div>
            </div>
            <div className="flex items-center gap-2 text-gray-700">
              <ChefHat className="w-5 h-5 text-orange-500" />
              <div>
                <div className="text-sm text-gray-500">Tipo de plato</div>
                <div className="font-semibold">{recipe.dish_type}</div>
              </div>
            </div>
            <div className="flex items-center gap-2 text-gray-700">
              <UtensilsCrossed className="w-5 h-5 text-orange-500" />
              <div>
                <div className="text-sm text-gray-500">Preparación</div>
                <div className="font-semibold">{recipe.prep_time} min</div>
              </div>
            </div>
          </div>

          <div className="mb-8">
            <h3 className="text-2xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <span className="w-1 h-6 bg-orange-500 rounded"></span>
              Ingredientes
            </h3>
            <ul className="space-y-3">
              {recipe.recipe_ingredients.map((ri) => (
                <li key={ri.id} className="flex items-start gap-3">
                  <span className="w-2 h-2 bg-orange-500 rounded-full mt-2 flex-shrink-0"></span>
                  <span className="text-gray-700">
                    <span className="font-semibold">{ri.quantity}</span> de {ri.ingredients.name}
                  </span>
                </li>
              ))}
            </ul>
          </div>

          <div>
            <h3 className="text-2xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <span className="w-1 h-6 bg-orange-500 rounded"></span>
              Instrucciones
            </h3>
            <div className="prose prose-lg max-w-none">
              {recipe.instructions.split('\n').map((instruction, index) => (
                <p key={index} className="text-gray-700 mb-3 leading-relaxed">
                  {instruction}
                </p>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
