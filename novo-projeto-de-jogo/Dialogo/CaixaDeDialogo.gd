extends MarginContainer
signal FimDialogo()

var TextoAtual : String;
var Dados : Dictionary;
@onready var Box = get_node("../");
@onready var OpcaoBase = $OpcaoTemplate;

func Iniciar(Dialogos : Dictionary):
	Dados = Dialogos
	TextoAtual = Dados.keys()[0]
	var respostas = Dados[TextoAtual]
	
	# Limpar botões antigos do container antes de criar novos
	for child in Box.get_children():
		if child != OpcaoBase:
			child.queue_free();

	if respostas.size() == 0:
		CriarBotao("...", respostas[0]);
	else:
		for texto_da_resposta in respostas.keys():
			var destino = respostas[texto_da_resposta];
			CriarBotao(texto_da_resposta, destino);

func CriarBotao(texto: String, destino: String):
	var novo_botao = OpcaoBase.duplicate();
	novo_botao.show();
	novo_botao.text = texto;
	novo_botao.set_meta("destino", destino);
	
	Box.add_child(novo_botao)
