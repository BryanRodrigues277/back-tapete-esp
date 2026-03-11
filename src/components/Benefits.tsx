import React from 'react';
import { Video, Smartphone, Wrench, Users, Gift, Award } from 'lucide-react';

const Benefits: React.FC = () => {
  const benefits = [
    {
      icon: Video,
      title: "📺 Videoclases Paso a Paso",
      description: "Aprende a hacer hermosas alfombras de crochet incluso sin experiencia, con explicaciones fáciles y didácticas."
    },
    {
      icon: Smartphone,
      title: "📱 Acceso Inmediato + App en el Celular",
      description: "Estudia donde quieras, cuando quieras."
    },
    {
      icon: Wrench,
      title: "🧶 Materiales Accesibles",
      description: "Usa materiales simples y accesibles — hilos, agujas y herramientas básicas de crochet."
    },
    {
      icon: Users,
      title: "💡 Perfecto Para Principiantes",
      description: "No es necesario tener experiencia en crochet antes. Es ideal para todas las edades y niveles."
    },
    {
      icon: Gift,
      title: "🎁 4 Bonos Exclusivos",
      description: "Lista de Proveedores, Clase de Precios, Cómo Fotografiar para Vender y Cómo Empacar y Enviar con Economía."
    },
    {
      icon: Award,
      title: "🧶 Técnicas de Crochet",
      description: "Aprende a hacer tus alfombras para que queden hermosas y perfectas con técnicas profesionales de crochet."
    }
  ];

  return (
    <section className="py-12 px-4 bg-gray-50">
      <div className="container mx-auto max-w-6xl">
        <h3 className="text-3xl md:text-4xl font-black text-center text-gray-800 mb-10 leading-tight">
          Resumen de Todo lo Que Vas a Recibir
        </h3>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          {benefits.map((benefit, index) => {
            const IconComponent = benefit.icon;
            return (
              <div
                key={index}
                className="bg-white p-8 rounded-2xl shadow-lg border border-gray-100 hover:shadow-xl hover:scale-105 transition-all duration-300 text-center"
                style={{ animationDelay: `${index * 0.1}s` }}
              >
                <div className="bg-purple-600 w-16 h-16 rounded-full flex items-center justify-center mx-auto mb-6 shadow-lg">
                  <IconComponent className="w-8 h-8 text-white" />
                </div>

                <h4 className="text-xl font-bold text-gray-800 mb-4 text-center">
                  {benefit.title}
                </h4>

                <p className="text-gray-600 leading-relaxed text-center">
                  {benefit.description}
                </p>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
};

export default Benefits;