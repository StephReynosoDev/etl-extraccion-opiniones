namespace CargaDimensiones.Modelos;

public class Resultado
{
    public string Nombre { get; set; } = "";
    public int Leidos { get; set; }
    public int Insertados { get; set; }
    public int Actualizados { get; set; }
    public int SinCambios { get; set; }
    public int Rechazados { get; set; }
    public int Omitidos { get; set; }
    public List<string> Motivos { get; set; } = new List<string>();
    public List<string> Errores { get; set; } = new List<string>();
}
