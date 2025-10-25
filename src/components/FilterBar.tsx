import { Search, SlidersHorizontal } from 'lucide-react';

interface FilterBarProps {
  searchTerm: string;
  onSearchChange: (value: string) => void;
  difficulty: string;
  onDifficultyChange: (value: string) => void;
  dishType: string;
  onDishTypeChange: (value: string) => void;
  sortBy: string;
  onSortByChange: (value: string) => void;
}

export function FilterBar({
  searchTerm,
  onSearchChange,
  difficulty,
  onDifficultyChange,
  dishType,
  onDishTypeChange,
  sortBy,
  onSortByChange
}: FilterBarProps) {
  return (
    <div className="bg-white rounded-xl shadow-sm p-6 mb-8">
      <div className="flex items-center gap-2 mb-4">
        <SlidersHorizontal className="w-5 h-5 text-gray-600" />
        <h2 className="text-lg font-semibold text-gray-900">Filtros y búsqueda</h2>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="relative">
          <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 w-5 h-5 text-gray-400" />
          <input
            type="text"
            placeholder="Buscar recetas..."
            value={searchTerm}
            onChange={(e) => onSearchChange(e.target.value)}
            className="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all"
          />
        </div>

        <select
          value={difficulty}
          onChange={(e) => onDifficultyChange(e.target.value)}
          className="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all bg-white"
        >
          <option value="">Todas las dificultades</option>
          <option value="Easy">Fácil</option>
          <option value="Medium">Medio</option>
          <option value="Hard">Difícil</option>
        </select>

        <select
          value={dishType}
          onChange={(e) => onDishTypeChange(e.target.value)}
          className="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all bg-white"
        >
          <option value="">Todos los tipos</option>
          <option value="Appetizer">Aperitivo</option>
          <option value="Main Course">Plato Principal</option>
          <option value="Dessert">Postre</option>
          <option value="Snack">Snack</option>
          <option value="Beverage">Bebida</option>
        </select>

        <select
          value={sortBy}
          onChange={(e) => onSortByChange(e.target.value)}
          className="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-transparent transition-all bg-white"
        >
          <option value="created_at">Más recientes</option>
          <option value="title">Nombre (A-Z)</option>
          <option value="prep_time">Tiempo de preparación</option>
          <option value="servings">Número de porciones</option>
        </select>
      </div>
    </div>
  );
}
