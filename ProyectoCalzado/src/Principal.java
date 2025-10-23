//importaciones que se usan
import java.util.ArrayList;
import java.util.List;


public class Principal {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		
		

		//declaracion de coleccion de objetos
		Zapatos zapato = new Zapatos("flexi",2000,5,true);
		Zapatos zapato2 = new Zapatos("Nike",3000,2,true);
		Zapatos zapato3 = new Zapatos("Adidas",1000,6,true);
		
		//declarar lista
		List<Zapatos>lista = new ArrayList<Zapatos>();
		
		//crud basico
		//agregar elementos a la lista .add
		lista.add(zapato);
		lista.add(zapato2);
		lista.add(zapato3);
		
		
		System.out.println("pruebas de git hub");
		System.out.println("Carlos RS");
		//mostrar elementos
		System.out.println(lista);
		//reserva de memoria
		Zapatos zapatoEncontr = null;
		//buscar los elementos de la lista y despues los imprime
		zapatoEncontr=lista.get(1);
		System.out.println(zapatoEncontr);
		//para editar primero lo buscamos 
		zapatoEncontr=lista.get(2);
		System.out.println("Se encotro el registro para editar: "+zapatoEncontr.getMarca());
		//se actualizan los valores
		zapatoEncontr.setPrecio(1500);
		zapatoEncontr.setEstatus(false);
		//se muestra la lista ya con las modificaciones
		System.out.println(lista);
		
		//eliminar registros
		lista.remove(0);
		//se muestra la lista ya con las modificaciones
		System.out.println(lista);
		
		
		
	}

}
