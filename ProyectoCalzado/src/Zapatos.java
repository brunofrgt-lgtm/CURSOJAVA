
public class Zapatos {
	

	private String marca;
	private float precio;
	private int existencia;
	private boolean estatus;
	public Zapatos() {
	}
	public Zapatos(String marca, float precio, int existencia, boolean estatus) {
		this.marca = marca;
		this.precio = precio;
		this.existencia = existencia;
		this.estatus = estatus;
	}
	@Override
	public String toString() {
		return "Zapatos [marca=" + marca + ", precio=" + precio + ", existencia=" + existencia + ", estatus=" + estatus
				+ "]\n";
	}
	public String getMarca() {
		return marca;
	}
	public void setMarca(String marca) {
		this.marca = marca;
	}
	public float getPrecio() {
		return precio;
	}
	public void setPrecio(float precio) {
		this.precio = precio;
	}
	public int getExistencia() {
		return existencia;
	}
	public void setExistencia(int existencia) {
		this.existencia = existencia;
	}
	public boolean isEstatus() {
		return estatus;
	}
	public void setEstatus(boolean estatus) {
		this.estatus = estatus;
	}
	
	
	
	
}
