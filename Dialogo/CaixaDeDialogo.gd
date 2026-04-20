extends MarginContainer
signal FimDialogo()

var Indice
var TextoAtual : String;
var Dados : Dictionary;
var C : int;
var respostasK;
var indicerespostasK = 0;
@onready var Box = get_parent();
@onready var timer = Box.get_node("CaixaDeDialogo/Timer1");
@onready var timer2 = Box.get_node("CaixaDeDialogo/Timer2");
@onready var OpcaoBase = Box.get_node("Opcoes")
@onready var TextoA : Label= Box.get_node("CaixaDeDialogo/CaixaTexto/Texto");

func Iniciar(Dialogos : Dictionary, Resposta : String):
	if Resposta == "#Fechar":
		Box.queue_free();
		return;
	if not Dialogos.is_empty():
		Dados = Dialogos;
	
	if Resposta == "": 	TextoAtual = Dados.keys()[0];
	else:	TextoAtual = Resposta;
	for I in Box.get_children():
		if I.name != "CaixaDeDialogo" and I.name != "Opcoes":
			I.queue_free();
			C=0;
	TextoA.text = TextoAtual
	TextoA.visible_characters = 0;
	var respostas = Dados[TextoAtual];
	respostasK = respostas.keys();
	indicerespostasK = 0;
	print("1");
	timer.start();

func OpcoesAparecer():
	if indicerespostasK < respostasK.size():
		var texto_resposta = respostasK[indicerespostasK]
		var destino = Dados[TextoAtual][texto_resposta]  # Pega o destino
		var novo_botao = OpcaoBase.duplicate();
		novo_botao.name = "Opcoes" + str(indicerespostasK);
		novo_botao.show();
		Box.add_child.call_deferred(novo_botao);
		novo_botao.get_node("CaixaTexto/Texto").text = texto_resposta;  # String
		novo_botao.get_node("Button").pressed.connect(Botao.bind(destino));
		indicerespostasK += 1;
	else:
		timer2.stop();
#
func Botao(destino : String):
	Iniciar({}, destino);

func _ready() -> void:
	timer.timeout.connect(LetrasAparece);
	print("timer2 é null? ", timer2 == null)
	timer2.timeout.connect(OpcoesAparecer);
	var arquivo = FileAccess.open("res://Datos/Dialogos.json", FileAccess.READ)
	if !arquivo: return
	var json = JSON.new();
	json.parse(arquivo.get_as_text());
	arquivo.close();
	Iniciar(json.data.get("inicio_npc1"), "");

func LetrasAparece() -> void:
	print(TextoA.visible_characters)
	if TextoA.visible_characters < TextoAtual.length():
		TextoA.visible_characters +=1
	else:
		timer.stop();
		timer2.start();

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Espaco"):
		if TextoA.visible_characters < TextoAtual.length():
			TextoA.visible_characters = -1;
			timer.stop();
			timer2.start();
