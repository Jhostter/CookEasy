import { ChefHat } from 'lucide-react';

export function Header() {
  return (
    <header className="bg-white shadow-sm border-b border-gray-200">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <div className="flex items-center gap-3">
          <ChefHat className="w-8 h-8 text-orange-500" />
          <div>
            <h1 className="text-3xl font-bold text-gray-900">CookEasy</h1>
            <p className="text-sm text-gray-600 mt-1">Descubre, organiza y crea tus recetas favoritas</p>
          </div>
        </div>
      </div>
    </header>
  );
}
