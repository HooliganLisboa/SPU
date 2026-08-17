<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Indenização por Ocupação Irregular</title>
<link rel="stylesheet" href="style.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.8.2/jspdf.plugin.autotable.min.js"></script>
<style>
*{box-sizing:border-box;margin:0;padding:0}
html,body{height:100%;margin:0;padding:0}
body{font-family:"rawline",-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,Helvetica,Arial,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol";font-weight:400;line-height:1.6;background-color:#fff;color:#333;display:flex;flex-direction:column;min-height:100vh}
main{flex-grow:1;width:100%;display:flex;flex-direction:column;align-items:center;justify-content:flex-start;padding:0}
.container{max-width:650px;margin:20px auto;padding:25px;border:1px solid #ccc;border-radius:8px;background-color:#fff;box-shadow:0 2px 5px rgba(0,0,0,0.1);width:100%;box-sizing:border-box}
.container.index-page{border:none;box-shadow:none;border-radius:0;background-color:#fff;margin-top:20px;margin-bottom:20px;max-width:1000px}
.simple-header-spu{padding:10px 0;margin-bottom:15px;width:100%;flex-shrink:0}
.simple-header-spu .container{max-width:650px;margin:0;padding:0 20px;background-color:transparent!important;border:none!important;border-radius:0!important;box-shadow:none!important}
.simple-header-spu .header-top-line{display:flex;align-items:center;margin-bottom:1px;flex-wrap:wrap}
.simple-header-spu .header-logo-text{font-size:3em;font-weight:600;color:#333;line-height:1;margin-right:25px;padding-right:0;position:relative;display:inline-block}
.simple-header-spu .header-logo-text::after{content:"";position:absolute;right:-13px;top:10%;bottom:10%;width:1px;background-color:#b0b0b0}
.simple-header-spu .header-ministry{font-size:1em;color:#444;line-height:1.3;font-weight:400}
.simple-header-spu .header-title-main{font-size:1.7em;color:#0056b3;font-weight:600;margin-bottom:0}
.simple-header-spu .header-subtitle-spu{font-size:1em;color:#555;font-weight:400;line-height:1.2}
.simple-header-spu .header-coord{font-size:0.85em;color:#555;font-weight:400;line-height:1.2;margin-top:3px}
.container .back-link-wrapper{margin:0.75rem 0 1.25rem 0 !important;max-width:none !important;padding:0 !important;width:auto !important}
.container .back-link-wrapper.back-link-bottom{margin:0.75rem 0 1.25rem 1.5rem !important;margin-top:1.5rem !important;width:auto !important}
.back-link{display:inline-flex;align-items:center;color:#0c447c;font-size:0.85rem;font-weight:600;text-decoration:none}
.back-link:hover{text-decoration:underline}
header h1{font-size:1.8em;text-align:center;font-weight:600;color:#1a1a18;letter-spacing:-0.01em}
.badge{display:inline-block;font-size:0.72rem;font-weight:600;padding:2px 8px;border-radius:4px;text-transform:uppercase;letter-spacing:0.04em}
.badge-law{background:#e1f5ee;color:#0f6e56;border:1px solid #9fe1cb}
.badge-portaria{background:#e6f1fb;color:#0c447c;border:1px solid #85b7eb}
a.badge,a.badge:hover,a.badge:visited{text-decoration:none}
.badge-links{display:flex;flex-wrap:wrap;gap:6px;align-items:center;justify-content:center;margin-top:6px}
.section{background:#fff;border:0.5px solid #d3d1c7;border-radius:10px;padding:1.5rem;margin-bottom:1.25rem}
.section-title{font-size:0.78rem;font-weight:700;color:#888780;text-transform:uppercase;letter-spacing:0.07em;margin-bottom:1rem;display:flex;align-items:center;gap:8px}
.section-title span.num{width:20px;height:20px;background:#2c2c2a;color:#fff;border-radius:50%;display:inline-flex;align-items:center;justify-content:center;font-size:0.65rem;font-weight:700;flex-shrink:0}
.section-bcb .section-title span.num, .section-proj .section-title span.num{background:#0c447c}
.field{margin-bottom:1.1rem}
.field label{display:block;font-size:0.83rem;font-weight:500;color:#444441;margin-bottom:6px}
.field label small{font-weight:400;color:#888780}
.field input,.field select{width:100%;padding:9px 12px;border:0.5px solid #b4b2a9;border-radius:7px;font-size:0.9rem;color:#2c2c2a;background:#fafaf8;outline:none;transition:border-color .15s}
.field input:focus,.field select:focus{border-color:#1d9e75;box-shadow:0 0 0 3px rgba(29,158,117,.12)}
.field input[type=number]{appearance:textfield;-moz-appearance:textfield}
.field .hint{font-size:0.77rem;color:#888780;margin-top:4px}
.row{display:grid;grid-template-columns:1fr 1fr;gap:1rem}
.row3{display:grid;grid-template-columns:1fr 1fr 1fr;gap:1rem}
@media(max-width:580px){.row,.row3{grid-template-columns:1fr}}
.toggle-group{display:flex;gap:8px;flex-wrap:wrap}
.toggle-group label{cursor:pointer}
.toggle-group input[type=radio]{display:none}
.toggle-group .pill{padding:7px 14px;border:0.5px solid #b4b2a9;border-radius:20px;font-size:0.82rem;color:#444441;background:#fafaf8;transition:all .15s;user-select:none}
.toggle-group input[type=radio]:checked+.pill{background:#2c2c2a;color:#fff;border-color:#2c2c2a}
.checkbox-list{display:flex;flex-direction:column;gap:8px}
.checkbox-list label{display:flex;align-items:flex-start;gap:10px;cursor:pointer;font-size:0.85rem;color:#2c2c2a}
.checkbox-list input[type=checkbox]{margin-top:2px;accent-color:#1d9e75;width:15px;height:15px;flex-shrink:0;cursor:pointer}
.sub-fields{background:#f4f3ef;border-radius:8px;padding:1rem;margin-top:0.75rem;border:0.5px solid #d3d1c7}
.sub-fields .field{margin-bottom:.75rem}
.sub-fields .field:last-child{margin-bottom:0}
.alert{border-radius:8px;padding:.85rem 1rem;font-size:0.83rem;margin-bottom:1rem;line-height:1.5}
.alert-info{background:#e1f5ee;color:#085041;border:0.5px solid #5dcaa5}
.alert-warn{background:#faeeda;color:#633806;border:0.5px solid #ef9f27}
.alert-blue{background:#e6f1fb;color:#0c447c;border:0.5px solid #85b7eb}
.alert-err{background:#fcebeb;color:#501313;border:0.5px solid #f09595}
.pvg-toggle{display:flex;gap:8px;margin-bottom:1rem;flex-wrap:wrap}
.pvg-toggle label{cursor:pointer;flex:1;min-width:200px}
.pvg-toggle input[type=radio]{display:none}
.pvg-toggle .pvg-pill{padding:10px 14px;border:1.5px solid #b4b2a9;border-radius:8px;font-size:0.82rem;color:#444441;background:#fafaf8;transition:all .15s;user-select:none;display:block;text-align:center}
.pvg-toggle input[type=radio]:checked+.pvg-pill{background:#faeeda;color:#633806;border-color:#ef9f27;font-weight:600}
.btn-calc{width:100%;padding:12px;background:#1d9e75;color:#fff;border:none;border-radius:8px;font-size:0.95rem;font-weight:600;cursor:pointer;transition:background .15s}
.btn-calc:hover{background:#0f6e56}
.btn-sec{padding:9px 16px;background:#fff;color:#0c447c;border:1.5px solid #378add;border-radius:7px;font-size:0.85rem;font-weight:600;cursor:pointer;transition:all .15s}
.btn-sec:hover{background:#e6f1fb}
.btn-add{padding:7px 14px;background:#f4f3ef;color:#444441;border:0.5px solid #d3d1c7;border-radius:6px;font-size:0.82rem;cursor:pointer;margin-top:.75rem;transition:all .15s}
.btn-add:hover{background:#e8e6e0}
.btn-calc-bcb{width:100%;padding:11px;background:#0c447c;color:#fff;border:none;border-radius:8px;font-size:0.9rem;font-weight:600;cursor:pointer;margin-top:.75rem;transition:background .15s;display:flex;align-items:center;justify-content:center;gap:8px}
.btn-calc-bcb:hover{background:#083366}
.btn-clear{width:100%;padding:10px;background:transparent;color:#888780;border:0.5px solid #d3d1c7;border-radius:8px;font-size:0.85rem;cursor:pointer;margin-top:8px;transition:all .15s}
.btn-clear:hover{background:#f4f3ef;color:#444441}
#resultado{display:none}
.result-card{background:#fff;border:0.5px solid #d3d1c7;border-radius:10px;overflow:hidden;margin-bottom:1.25rem}
.result-header{padding:1rem 1.25rem;border-bottom:0.5px solid #e8e6e0;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:8px}
.result-header h3{font-size:0.9rem;font-weight:600;color:#1a1a18}
.result-body{padding:1rem 1.25rem}
.result-row{display:flex;justify-content:space-between;align-items:baseline;padding:6px 0;border-bottom:0.5px solid #f1efe8;font-size:0.85rem;gap:8px}
.result-row:last-child{border-bottom:none}
.result-row .lbl{color:#5f5e5a;flex:1}
.result-row .val{font-weight:600;color:#1a1a18;text-align:right}
.result-row .val.red{color:#a32d2d}
.total-box{background:#f4f3ef;border-radius:8px;padding:1rem 1.25rem;margin-top:.75rem;border:0.5px solid #d3d1c7}
.total-box .tbl{font-size:0.75rem;text-transform:uppercase;letter-spacing:0.06em;color:#888780;font-weight:700}
.total-box .tbv{font-size:1.5rem;font-weight:700;color:#1a1a18;letter-spacing:-0.02em;margin-top:2px}
.total-box .tbs{font-size:0.77rem;color:#888780;margin-top:2px}
.fundamento{background:#e6f1fb;border:0.5px solid #85b7eb;border-radius:8px;padding:.85rem 1rem;font-size:0.78rem;color:#0c447c;line-height:1.5;margin-top:.75rem}
.steps-list{list-style:none;padding:0}
.steps-list li{padding:8px 0;border-bottom:0.5px solid #f1efe8;font-size:0.83rem;display:flex;gap:8px;align-items:flex-start}
.steps-list li:last-child{border-bottom:none}
.steps-list li::before{content:'→';color:#1d9e75;font-weight:700;flex-shrink:0}
.cm-wrap{overflow-x:auto;margin-top:1rem}
.cm-table,.cm-inp-table{width:100%;border-collapse:collapse;font-size:0.85rem;border:1px solid #ccc}
.cm-table th,.cm-inp-table th{background:#e9ecef;color:#333;font-weight:600;padding:8px 10px;border:1px solid #ccc;text-align:center}
.cm-table td,.cm-inp-table td{padding:8px 10px;border:1px solid #ddd;text-align:center;color:#333;vertical-align:middle}
.cm-table td.r{text-align:right}
.cm-table td.bold{font-weight:700}
.cm-table tbody tr:nth-child(even) td,.cm-inp-table tbody tr:nth-child(even) td{background:#f8f9fa}
.cm-table tfoot tr td{background:#d1e7dd;color:#0a3622;font-weight:700;border-top:2px solid #28a745}
.cm-input{padding:5px 7px;border:0.5px solid #b4b2a9;border-radius:5px;font-size:0.82rem;background:#fff;color:#2c2c2a;outline:none;width:100%}
.cm-input:focus{border-color:#0c447c;box-shadow:0 0 0 2px rgba(12,68,124,.1)}
.loading-box{display:flex;align-items:center;gap:10px;padding:1rem;background:#e6f1fb;border-radius:8px;color:#0c447c;font-size:0.85rem;margin-top:1rem}
.spinner{width:18px;height:18px;border:2px solid #85b7eb;border-top-color:#0c447c;border-radius:50%;animation:spin .7s linear infinite;flex-shrink:0}
@keyframes spin{to{transform:rotate(360deg)}}
.cm-subtitle{font-size:0.77rem;color:#888780;margin-bottom:.75rem}
.cm-nota{font-size:0.74rem;color:#633806;background:#faeeda;border:0.5px solid #ef9f27;border-radius:6px;padding:8px 12px;margin-top:.75rem;white-space:pre-line;line-height:1.6}
.divider{border:none;border-top:2px dashed #d3d1c7;margin:2rem 0}
.hidden{display:none!important}
.btn-pdf{width:100%;padding:11px;background:#fff;color:#0c447c;border:1.5px solid #378add;border-radius:8px;font-size:0.9rem;font-weight:600;cursor:pointer;margin-top:10px;transition:all .15s;display:flex;align-items:center;justify-content:center;gap:8px}
.btn-pdf:hover{background:#e6f1fb}
.section{background:transparent;border:none;border-radius:0;border-bottom:1px solid #eee;padding:1.5rem 0;margin-bottom:0}
.section-title{font-size:1.1rem;font-weight:600;color:#333;text-transform:none;letter-spacing:0;margin-bottom:1rem}
.section-title span.num{width:24px;height:24px;font-size:0.75rem;background:#007bff;color:#fff}
.field{margin-bottom:0}
.field label{display:block;font-size:1rem;font-weight:600;color:#333;margin-bottom:5px;margin-top:12px}
.field input,.field select{width:100%;max-width:100%;padding:10px;margin-bottom:10px;border:1px solid #ccc;border-radius:4px;font-size:0.95rem;font-family:inherit;background:#fff;color:#333;box-shadow:none;outline:none}
.field input:focus,.field select:focus{border-color:#007bff;box-shadow:0 0 0 2px rgba(0,123,255,.25)}
.field .hint{font-size:0.85rem;color:#666;margin-top:2px}
.btn-calc,.btn-calc-bcb,.btn-sec,.btn-add,.btn-pdf{color:#fff;padding:12px 20px;border:none;border-radius:4px;cursor:pointer;font-size:0.95rem;transition:background-color .2s ease;width:100%;margin-bottom:15px;font-family:inherit;font-weight:600;display:inline-flex;align-items:center;justify-content:center;gap:8px;text-decoration:none}
.btn-calc{background:#28a745}
.btn-calc:hover{background:#218838}
.btn-calc-bcb{background:#007bff}
.btn-calc-bcb:hover{background:#0056b3}
.btn-sec,.btn-add,.btn-pdf{background:#6c757d}
.btn-sec:hover,.btn-add:hover,.btn-pdf:hover{background:#5a6268}
.btn-pdf{background:#dc3545}
.btn-pdf:hover{background:#c82333}
@media(max-width:600px){
  .simple-header-spu .container{padding-left:15px;padding-right:15px}
  .simple-header-spu .header-top-line{align-items:flex-start}
  .simple-header-spu .header-logo-text{font-size:2.5em;margin-right:0;margin-bottom:5px}
  .simple-header-spu .header-logo-text::after{display:none}
  .simple-header-spu .header-ministry{font-size:0.9em;margin-left:0;width:100%;line-height:1.4}
  .simple-header-spu .header-title-main{font-size:1.4em}
  .simple-header-spu .header-subtitle-spu{font-size:0.9em}
  .simple-header-spu .header-coord{font-size:0.8em}
  .container{padding:15px;margin-left:10px;margin-right:10px;width:auto}
  .container.index-page{margin-left:10px;margin-right:10px}
  main{padding-top:0;padding-bottom:20px}
}
</style>
</head>
<body>
<header class="simple-header-spu">
  <div class="container">
    <div class="header-top-line">
      <span class="header-logo-text">SPU</span>
      <span class="header-ministry">Ministério da Gestão e da Inovação<br>em Serviços Públicos</span>
    </div>
    <div class="header-title-main">Calculadoras da Fiscalização</div>
    <div class="header-subtitle-spu">Secretaria do Patrimônio da União</div>
    <div class="header-coord">Coordenação-Geral de Fiscalização</div>
  </div>
</header>
<main>
<div class="container index-page">
  <header>
    <img src="assets/images/Indeniza.jpg" alt="Símbolo cifrão" class="selection-image" style="width:110px;margin:0 auto 15px auto;display:block">
    <h1>Indenização por Ocupação Irregular</h1>
    <p class="badge-links">
      <a href="https://www.in.gov.br/web/dou/-/instrucao-normativa-spu/mgi-n-304-de-30-de-julho-de-2026-722990682" target="_blank" class="badge badge-portaria">Instrução Normativa SPU/MGI Nº 304, DE 30 DE JULHO DE 2026</a>
      <a href="https://in.gov.br/web/dou/-/portaria-spu/mgi-n-249-de-9-de-janeiro-de-2026-681153493" target="_blank" class="badge badge-portaria hidden">Portaria SPU/MGI nº 249/2026 – R$ 124,11/m²</a>
      <a href="https://www.planalto.gov.br/ccivil_03/decreto-lei/1965-1988/del2398.htm" target="_blank" class="badge badge-portaria">Decreto-Lei nº 2.398/1987</a>
      <a href="https://www.planalto.gov.br/ccivil_03/leis/l9636.htm" target="_blank" class="badge badge-portaria">Lei nº 9.636, DE 15 DE MAIO DE 1998</a>
    </p>
  </header>

  <div class="back-link-wrapper">
    <a href="index.html" class="back-link">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:middle;margin-right:6px"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg>
      Voltar para Seleção
    </a>
  </div>

  <div class="section">
    <div class="section-title" style="font-size:1.2rem;text-transform:uppercase">DADOS DA FISCALIZAÇÃO</div>
    <div class="row">
      <div class="field"><label>Nº do processo SEI / NUP</label><input type="text" id="num_processo" placeholder="Ex: 04972.000001/2026-00"></div>
      <div class="field"><label>Nº do Auto de Infração</label><input type="text" id="num_auto" placeholder="Ex: 2026/001"></div>
    </div>
    <div class="field"><label>Data da fiscalização</label><input type="date" id="data_fisc"></div>
    <div class="field"><label>Endereço / localização do imóvel</label><input type="text" id="endereco" placeholder="Ex: Praia de Iracema, Fortaleza/CE – Terreno de Marinha"></div>
    <div class="field"><label>Identificação do responsável / autuado <small>(opcional)</small></label><input type="text" id="autuado" placeholder="Ex: João da Silva – CPF 000.000.000-00"></div>
  </div>

  <div class="section section-bcb">
    <div class="section-title" style="font-size:1.2rem;text-transform:uppercase">CÁLCULO DA INDENIZAÇÃO CORRIGIDA MONETARIAMENTE</div>

    <div class="alert alert-blue">
      <strong>Como funciona:</strong> Informe o período de ocupação e o valor do domínio pleno do imóvel (VDP), ou da PVG por m², para cada ano (ou fração de ano) de ocupação irregular. A ferramenta consulta o índice escolhido no Banco Central (BCB) e corrige os valores até a data de referência, gerando a tabela de indenização período a período — conforme o modelo da SPU. A data de notificação do autuado é necessária para a determinação do período exigível.
    </div>

    <div class="row3">
      <div class="field"><label>Data de início da ocupação</label><input type="date" id="cm_inicio"><div class="hint">Início da posse ou ocupação irregular.</div></div>
      <div class="field"><label>Data de notificação do autuado</label><input type="date" id="data_notific" required><div class="hint">Data da notificação do autuado. Obrigatória para o corte do período exigível.</div></div>
      <div class="field"><label>Data de fim da ocupação <small>(opcional)</small></label><input type="date" id="cm_fim"><div class="hint">Data da desocupação. Se não informada, será usada a data de realização dos cálculos.</div></div>
    </div>

    <div class="row">
      <div class="field"><label>Data de realização dos cálculos</label><input type="date" id="cm_data_calc" oninput="var r=document.getElementById('cm_data_ref');if(this.value&&r) r.value=this.value.substring(0,7);"><div class="hint">Data do cálculo. Usada como data de fim quando a data de desocupação não for informada. Atualiza a data de referência para correção.</div></div>
    </div>

    <div class="row">
      <div class="field">
        <label>Índice de correção</label>
        <select id="cm_indice">
          <option value="433">IPCA – Índice Nacional de Preços ao Consumidor Amplo</option>
          <option value="188">INPC – Índice Nacional de Preços ao Consumidor</option>
          <option value="189">IGP-M – Índice Geral de Preços do Mercado</option>
          <option value="190">IGP-DI – Índice Geral de Preços – Disponibilidade Interna</option>
        </select>
        <div class="hint">IPCA é o índice padrão para correção patrimonial pela SPU (Art. 389, parágrafo único, do Código Civil).</div>
      </div>
      <div class="field">
        <label>Data de referência para correção <small>(mês/ano)</small></label>
        <input type="month" id="cm_data_ref">
        <div class="hint">Data até a qual os valores da indenização serão corrigidos (geralmente a data do cálculo ou da desocupação).</div>
      </div>
    </div>

    <button class="btn-calc" onclick="gerarPeriodos()">
      <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><line x1="3" y1="9" x2="21" y2="9"/><line x1="3" y1="15" x2="21" y2="15"/><line x1="9" y1="3" x2="9" y2="21"/><line x1="15" y1="3" x2="15" y2="21"/></svg>
      Preparar Cálculo
    </button>

    <div id="cm_tabela_input" class="hidden" style="margin-top:1.25rem">
      <div style="font-size:0.83rem;font-weight:600;color:#444441;margin-bottom:.6rem">Períodos gerados — informe o VDP do imóvel, ou a área e o valor por m² (PVG) de cada período:</div>
      <div class="cm-wrap">
        <table class="cm-inp-table" style="min-width:680px">
          <thead>
            <tr>
              <th style="width:45px">Período</th>
              <th style="width:90px">Data base</th>
              <th style="width:80px">Ano Base</th>
              <th style="width:110px">VDP (R$)</th>
              <th style="width:95px">Área (m²)</th>
              <th style="width:110px">PVG (R$/m²)</th>
              <th style="width:50px"></th>
            </tr>
          </thead>
          <tbody id="cm_ptbody"></tbody>
        </table>
      </div>
      <button class="btn-calc-bcb" onclick="calcularCorrecao()">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="3" width="16" height="18" rx="2" ry="2"/><line x1="8" y1="7" x2="16" y2="7"/><line x1="8" y1="11" x2="16" y2="11"/><line x1="8" y1="15" x2="10" y2="15"/><line x1="14" y1="15" x2="16" y2="15"/><line x1="8" y1="19" x2="10" y2="19"/><line x1="14" y1="19" x2="16" y2="19"/></svg>
        Calcular Indenização Corrigida
      </button>
    </div>

    <div id="cm_loading" class="loading-box hidden">
      <div class="spinner"></div>
      <span id="cm_loading_msg">Consultando dados do Banco Central do Brasil... Aguarde.</span>
    </div>

    <div id="cm_errors" class="alert alert-err hidden" style="margin-top:.75rem"></div>

    <div id="cm_resultado" class="hidden" style="margin-top:1.5rem">
      <div style="font-size:0.85rem;font-weight:700;color:#2c2c2a;margin-bottom:.3rem">Valores Atualizados</div>
      <div class="cm-subtitle" id="cm_subtitulo"></div>
      <div class="cm-wrap">
        <table class="cm-table" id="cm_rtable">
          <thead>
            <tr>
              <th>Período</th>
              <th>Data base</th>
              <th>Ano Base PVG</th>
              <th>Valor Base (R$)<br><small style="font-weight:400">PVG/m² ou VDP</small></th>
              <th>Fator de<br>correção</th>
              <th>Valor Atualizado<br><small style="font-weight:400">R$ (m² ou VDP/área)</small></th>
              <th>Valor do imóvel<br><small style="font-weight:400">R$</small></th>
              <th>10% do VDP/Ano<br><small style="font-weight:400">R$</small></th>
            </tr>
          </thead>
          <tbody id="cm_rtbody"></tbody>
          <tfoot>
            <tr>
              <td colspan="7" style="text-align:right;padding-right:12px">Total</td>
              <td class="r bold" id="cm_total_vdp"></td>
            </tr>
          </tfoot>
        </table>
      </div>
      <div id="cm_nota" class="cm-nota hidden"></div>

      <button class="btn-pdf" onclick="gerarPDFCorrecao()" style="margin-top:1rem">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><text x="5.5" y="19" font-size="6" fill="currentColor" font-weight="bold" font-family="sans-serif">PDF</text></svg>
        Gerar PDF da Memória de Cálculo
      </button>
    </div>
  </div>

</div><script>
/* ══════════════════════════════════════════════════
   UTILITÁRIOS GLOBAIS
══════════════════════════════════════════════════ */
function fmt(v){ return v.toLocaleString('pt-BR',{style:'currency',currency:'BRL',minimumFractionDigits:2}); }
function fmtN(v,d){ d=d===undefined?2:d; return v.toLocaleString('pt-BR',{minimumFractionDigits:d,maximumFractionDigits:d}); }
function fmtDate(s){ if(!s) return ''; var p=s.split('-'); return p[2]+'/'+p[1]+'/'+p[0]; }

function parseLocalDate(str){
  var p=str.split('-');
  return new Date(parseInt(p[0]), parseInt(p[1])-1, parseInt(p[2]), 12,0,0);
}
function toISO(d){
  return d.getFullYear()+'-'+String(d.getMonth()+1).padStart(2,'0')+'-'+String(d.getDate()).padStart(2,'0');
}
function addOneYear(d){
  var n=new Date(d);
  n.setFullYear(n.getFullYear()+1);
  return n;
}

/* ══════════════════════════════════════════════════
   VARIÁVEIS GLOBAIS DE ESTADO
══════════════════════════════════════════════════ */
var dadosCalculo={};
var cmPeriodos=[];
var dadosCorrecao={};
var dadosProjecao={};

/* ══════════════════════════════════════════════════
   SEÇÕES 1-4 — CALCULADORA PRINCIPAL
══════════════════════════════════════════════════ */
function atualizarFormulario(){
  ['construcao','cerca','muro','equipamento','desmatamento'].forEach(function(c){
    var el=document.getElementById('sub_'+c);
    if(el) el.classList.toggle('hidden',!document.getElementById('chk_'+c).checked);
  });
  var tipo=document.querySelector('input[name=tipo_imovel]:checked');
  document.getElementById('bloco_indenizacao').classList.toggle('hidden',!(tipo&&tipo.value==='dominial'));
}

function atualizarFonteInden(){
  var isSimples = document.getElementById('chk_inden_simples').checked;
  var isSec5 = document.getElementById('chk_inden_sec5').checked;
  var isSec6 = document.getElementById('chk_inden_sec6').checked;
  
  var bSimples = document.getElementById('bloco_inden_simples');
  if(bSimples) bSimples.classList.toggle('hidden', !isSimples);
  
  var bMsg = document.getElementById('bloco_inden_msg');
  if(bMsg) {
    bMsg.classList.toggle('hidden', !(isSec5 || isSec6));
    var msgs = [];
    if(isSec5) msgs.push("Seção 5 (Correção Monetária)");
    if(isSec6) msgs.push("Seção 6 (Capitalização/Descapitalização)");
    if(msgs.length > 0) {
      bMsg.innerHTML = "<strong>Atenção:</strong> Os valores correspondentes serão importados automaticamente da(s) seguinte(s) seção(ões): <strong>" + msgs.join(' e ') + "</strong>. Certifique-se de realizar os cálculos prévios nas seções correspondentes para correta consolidação do Auto de Infração.";
    }
  }
}

function formatDateBR(s){
  if(!s) return '';
  var p=s.split('-');
  return p[2]+'/'+p[1]+'/'+p[0];
}

function gerarAniversarios(){
  var inicio=document.getElementById('pvg_inicio').value;
  var qtd=parseInt(document.getElementById('pvg_qtd').value)||1;
  if(qtd<1) qtd=1; if(qtd>10) qtd=10;
  var tbody=document.getElementById('pvg_aniv_tbody');
  tbody.innerHTML='';

  var dataInicio=inicio ? new Date(parseInt(inicio.split('-')[0]), parseInt(inicio.split('-')[1])-1, parseInt(inicio.split('-')[2])) : null;

  for(var i=1;i<=qtd;i++){
    var tr=document.createElement('tr');
    var dtIni='', dtFim='';
    if(dataInicio){
      var dIni=new Date(dataInicio); dIni.setFullYear(dIni.getFullYear()+i-1);
      var dFim=new Date(dIni); dFim.setFullYear(dFim.getFullYear()+1); dFim.setDate(dFim.getDate()-1);
      dtIni=dIni.getFullYear()+'-'+String(dIni.getMonth()+1).padStart(2,'0')+'-'+String(dIni.getDate()).padStart(2,'0');
      dtFim=dFim.getFullYear()+'-'+String(dFim.getMonth()+1).padStart(2,'0')+'-'+String(dFim.getDate()).padStart(2,'0');
    }
    tr.innerHTML=
      '<td style="font-weight:700">'+i+'</td>'+
      '<td style="font-size:0.74rem;white-space:nowrap">'+(dtIni?formatDateBR(dtIni):'—')+'</td>'+
      '<td style="font-size:0.74rem;white-space:nowrap">'+(dtFim?formatDateBR(dtFim):'—')+'</td>'+
      '<td><input type="number" id="pvg_aniv_area_'+i+'" class="cm-input" step="0.01" min="0" placeholder="m²" style="text-align:right" oninput="atualizarPVGPreview()"></td>'+
      '<td><input type="number" id="pvg_aniv_m2_'+i+'" class="cm-input" step="0.01" min="0" placeholder="R$/m²" style="text-align:right" oninput="atualizarPVGPreview()"></td>'+
      '<td><input type="number" id="pvg_aniv_vdp_'+i+'" class="cm-input" step="0.01" min="0" placeholder="ou VDP" style="text-align:right" oninput="atualizarPVGPreview()"></td>';
    tbody.appendChild(tr);
  }
  atualizarPVGPreview();
}

function atualizarPVGPreview(){
  var qtd=parseInt(document.getElementById('pvg_qtd').value)||1;
  var total=0;
  for(var i=1;i<=qtd;i++){
    var area=parseFloat(document.getElementById('pvg_aniv_area_'+i).value)||0;
    var m2=parseFloat(document.getElementById('pvg_aniv_m2_'+i).value)||0;
    var vdp=parseFloat(document.getElementById('pvg_aniv_vdp_'+i).value)||0;
    var base=vdp>0?vdp:(area*m2);
    total+=base*0.10;
  }
  var pv=document.getElementById('pvg_preview');
  document.getElementById('pvg_preview_val').textContent=fmt(total);
  pv.style.display=total>0?'block':'none';
}

function getAniversarios(){
  var qtd=parseInt(document.getElementById('pvg_qtd').value)||1;
  var arr=[];
  for(var i=1;i<=qtd;i++){
    var inicio=document.getElementById('pvg_inicio').value;
    var dataInicio=inicio ? new Date(parseInt(inicio.split('-')[0]), parseInt(inicio.split('-')[1])-1, parseInt(inicio.split('-')[2])) : null;
    var dIni=dataInicio?new Date(dataInicio):null; if(dIni) dIni.setFullYear(dIni.getFullYear()+i-1);
    var dFim=dIni?new Date(dIni):null; if(dFim){dFim.setFullYear(dFim.getFullYear()+1); dFim.setDate(dFim.getDate()-1);}
    var area=parseFloat(document.getElementById('pvg_aniv_area_'+i).value)||0;
    var m2=parseFloat(document.getElementById('pvg_aniv_m2_'+i).value)||0;
    var vdp=parseFloat(document.getElementById('pvg_aniv_vdp_'+i).value)||0;
    var base=vdp>0?vdp:(area*m2);
    arr.push({
      num:i,
      ini:dIni?dIni.getFullYear()+'-'+String(dIni.getMonth()+1).padStart(2,'0')+'-'+String(dIni.getDate()).padStart(2,'0'):'',
      fim:dFim?dFim.getFullYear()+'-'+String(dFim.getMonth()+1).padStart(2,'0')+'-'+String(dFim.getDate()).padStart(2,'0'):'',
      area:area,pvgM2:m2,vdp:vdp,base:base,inden:base*0.10
    });
  }
  return arr;
}

document.addEventListener('DOMContentLoaded',function(){
  var dCalc=document.getElementById('cm_data_calc');
  if(dCalc && !dCalc.value) dCalc.value=toISO(new Date());
  var dRef=document.getElementById('cm_data_ref');
  if(dRef && !dRef.value && dCalc && dCalc.value) dRef.value=dCalc.value.substring(0,7);

  // gerarAniversarios();

  var projTipoEl = document.getElementById('proj_tipo');
  if(projTipoEl){
    projTipoEl.addEventListener('change', function(){
      var hint = document.getElementById('proj_hint_tipo');
      if(this.value === 'descapitalizar') hint.textContent = "Descapitalizar: dividir pela inflação (descobrir passado).";
      else hint.textContent = "Capitalizar: multiplicar pela inflação (projetar futuro).";
    });
  }
});

function calcular(){
  var tipo=document.querySelector('input[name=tipo_imovel]:checked');
  if(!tipo){alert('Selecione o tipo do imóvel (Passo 2).');return;}
  var valorM2=parseFloat(document.getElementById('valor_m2').value)||124.11;
  var meses=parseInt(document.getElementById('meses_infracao').value)||1;
  var areaTotal=0,linhas=[],temMulta=false;

  if(document.getElementById('chk_construcao').checked){
    var a=parseFloat(document.getElementById('area_construcao').value)||0;
    if(a<=0){alert('Informe a área da construção/aterro (m²).');return;}
    areaTotal+=a;linhas.push({desc:'Construção / aterro',area:a,mem:fmtN(a)+' m²'});temMulta=true;
  }
  if(document.getElementById('chk_cerca').checked){
    var ec=parseFloat(document.getElementById('ext_cerca').value)||0;
    if(ec<=0){alert('Informe a extensão da cerca (m lineares).');return;}
    var ac=parseFloat((ec*0.10).toFixed(4));
    areaTotal+=ac;linhas.push({desc:'Cerca ('+fmtN(ec,1)+' m lin.)',area:ac,mem:fmtN(ec,1)+' m × 0,10 m = '+fmtN(ac,4)+' m²'});temMulta=true;
  }
  if(document.getElementById('chk_muro').checked){
    var em=parseFloat(document.getElementById('ext_muro').value)||0;
    if(em<=0){alert('Informe a extensão do muro (m lineares).');return;}
    var am=parseFloat((em*0.15).toFixed(4));
    areaTotal+=am;linhas.push({desc:'Muro ('+fmtN(em,1)+' m lin.)',area:am,mem:fmtN(em,1)+' m × 0,15 m = '+fmtN(am,4)+' m²'});temMulta=true;
  }
  if(document.getElementById('chk_equipamento').checked){
    var ae=parseFloat(document.getElementById('area_equip').value)||0;
    if(ae<=0){alert('Informe a área de projeção do equipamento (m²).');return;}
    areaTotal+=ae;linhas.push({desc:'Equipamento(s)',area:ae,mem:fmtN(ae)+' m²'});temMulta=true;
  }
  if(document.getElementById('chk_desmatamento').checked){
    var ad=parseFloat(document.getElementById('area_desmat').value)||0;
    if(ad<=0){alert('Informe a área desmatada (m²).');return;}
    areaTotal+=ad;linhas.push({desc:'Desmatamento',area:ad,mem:fmtN(ad)+' m²'});temMulta=true;
  }

  var somenteOcupacao=document.getElementById('chk_ocupacao').checked&&!temMulta;
  var totalMensalMulta=0,totalAcumuladoMulta=0;
  document.getElementById('res_multa_card').classList.toggle('hidden',!temMulta);
  document.getElementById('res_ocupacao_card').classList.toggle('hidden',!somenteOcupacao);

  if(temMulta){
    totalMensalMulta=areaTotal*valorM2;totalAcumuladoMulta=totalMensalMulta*meses;
    var html='';
    linhas.forEach(function(l){var v=l.area*valorM2;html+='<div class="result-row"><span class="lbl">'+l.desc+'<br><small style="color:#b4b2a9">'+l.mem+' × '+fmt(valorM2)+'/m²</small></span><span class="val red">'+fmt(v)+'/mês</span></div>';});
    if(linhas.length>1) html+='<div class="result-row"><span class="lbl" style="font-weight:600">Área total apurada</span><span class="val">'+fmtN(areaTotal,4)+' m²</span></div>';
    document.getElementById('res_multa_linhas').innerHTML=html;
    document.getElementById('res_multa_mensal').textContent=fmt(totalMensalMulta);
    document.getElementById('res_multa_sub').textContent='R$ '+fmtN(valorM2)+'/m² × '+fmtN(areaTotal,4)+' m²';
    document.getElementById('res_meses_label').textContent=meses+(meses===1?' mês':' meses');
    document.getElementById('res_multa_total').textContent=fmt(totalAcumuladoMulta);
  }

  var totalInden=0, isDominial=tipo.value==='dominial';
  var aniversarios=[];
  
  var isSimples = document.getElementById('chk_inden_simples').checked;
  var isSec5 = document.getElementById('chk_inden_sec5').checked;
  var isSec6 = document.getElementById('chk_inden_sec6').checked;

  var fontesInden = [];
  if(isSimples && isDominial) fontesInden.push('simples');
  if(isSec5 && isDominial) fontesInden.push('sec5');
  if(isSec6 && isDominial) fontesInden.push('sec6');
  
  document.getElementById('res_indenizacao_card').classList.toggle('hidden',!isDominial);

  var htmlI='';
  var detalhesInden = { simples: 0, sec5: 0, sec6: 0, anosSimples: 0, anosSec5: 0, anosSec6: 0 };

  if(isDominial){
    if(fontesInden.length === 0) {
      htmlI+='<div class="result-row"><span class="lbl">Origem do Cálculo</span><span class="val">Desconsiderada conforme seleção</span></div>';
    } else {
      if(isSimples){
        if(!document.getElementById('pvg_inicio').value){alert('Cálculo Simples: Informe a data de início da ocupação.');return;}
        aniversarios=getAniversarios();
        if(aniversarios.length===0){alert('Cálculo Simples: Gere ao menos um aniversário de ocupação.');return;}

        var subtotalSimples=0,erro=0;
        aniversarios.forEach(function(per){ if(per.base<=0 && erro===0) erro=per.num; });
        if(erro>0){alert('Aniversário '+erro+': informe a área e o PVG/m², ou o VDP do imóvel.');return;}
        aniversarios.forEach(function(per){ subtotalSimples+=per.inden; });

        detalhesInden.simples=subtotalSimples;
        detalhesInden.anosSimples=aniversarios.length;
        detalhesInden.periodosSimples=aniversarios;
        totalInden+=subtotalSimples;

        htmlI+='<div style="font-size:0.75rem;font-weight:700;color:#633806;margin-top:8px;border-bottom:1px solid #ef9f27;padding-bottom:2px;margin-bottom:6px">▶ Cálculo Simples por Aniversários</div>';
        aniversarios.forEach(function(per){
          htmlI+='<div class="result-row"><span class="lbl">Ano '+per.num+' ('+formatDateBR(per.ini)+' a '+formatDateBR(per.fim)+')</span><span class="val">'+fmt(per.inden)+'</span></div>';
          if(per.vdp>0){
            htmlI+='<div class="result-row" style="padding-left:12px"><span class="lbl"><small style="color:#888780">VDP informado</small></span><span class="val" style="font-size:0.8rem">'+fmt(per.vdp)+' × 10%</span></div>';
          } else {
            htmlI+='<div class="result-row" style="padding-left:12px"><span class="lbl"><small style="color:#888780">'+fmtN(per.area,2)+' m² × '+fmt(per.pvgM2)+'/m²</small></span><span class="val" style="font-size:0.8rem">'+fmt(per.base)+' × 10%</span></div>';
          }
        });
        htmlI+='<div class="result-row"><span class="lbl">Subtotal ('+aniversarios.length+' período(s))</span><span class="val" style="font-weight:700">'+fmt(detalhesInden.simples)+'</span></div>';
      }

      if(isSec5){
        if (!dadosCorrecao.totalVdp) { alert('Você selecionou importar da Seção 5. Por favor, calcule a Correção Monetária via BCB primeiro.'); return; }
        detalhesInden.sec5 = dadosCorrecao.totalVdp;
        detalhesInden.anosSec5 = dadosCorrecao.results.filter(function(r){ return !r.errored; }).length;
        totalInden += detalhesInden.sec5;

        htmlI+='<div style="font-size:0.75rem;font-weight:700;color:#633806;margin-top:12px;border-bottom:1px solid #ef9f27;padding-bottom:2px;margin-bottom:6px">▶ Importado da Seção 5 (Correção BCB)</div>';
        htmlI+='<div class="result-row"><span class="lbl">Períodos Apurados</span><span class="val">'+detalhesInden.anosSec5+'</span></div>';
        htmlI+='<div class="result-row"><span class="lbl">Subtotal (Seção 5)</span><span class="val" style="font-weight:700">'+fmt(detalhesInden.sec5)+'</span></div>';
      }

      if(isSec6){
        if (dadosProjecao.totalVdpNum === undefined) { alert('Você selecionou importar da Seção 6. Por favor, calcule a Capitalização / Descapitalização via BCB primeiro.'); return; }
        detalhesInden.sec6 = dadosProjecao.totalVdpNum;
        detalhesInden.anosSec6 = dadosProjecao.results.length;
        totalInden += detalhesInden.sec6;

        htmlI+='<div style="font-size:0.75rem;font-weight:700;color:#633806;margin-top:12px;border-bottom:1px solid #ef9f27;padding-bottom:2px;margin-bottom:6px">▶ Importado da Seção 6 (Projeção BCB)</div>';
        htmlI+='<div class="result-row"><span class="lbl">Períodos Apurados</span><span class="val">'+detalhesInden.anosSec6+'</span></div>';
        htmlI+='<div class="result-row"><span class="lbl">Subtotal (Seção 6)</span><span class="val" style="font-weight:700">'+fmt(detalhesInden.sec6)+'</span></div>';
      }
    }
    document.getElementById('res_inden_linhas').innerHTML=htmlI;
    document.getElementById('res_inden_total').textContent=fmt(totalInden);
    if(fontesInden.length === 0) {
      document.getElementById('res_inden_sub').textContent='Nenhum valor de indenização foi somado ao auto de infração.';
    } else {
      document.getElementById('res_inden_sub').textContent='Soma das origens selecionadas. Período exigível: 5 anos anteriores ao conhecimento.';
    }
  }

  var grandTotal=totalAcumuladoMulta+totalInden;
  var htmlT='';
  if(temMulta){htmlT+='<div class="result-row"><span class="lbl">Multa mensal (recorrente)</span><span class="val red">'+fmt(totalMensalMulta)+'/mês</span></div>';htmlT+='<div class="result-row"><span class="lbl">Multa acumulada ('+meses+(meses===1?' mês':' meses')+')</span><span class="val red">'+fmt(totalAcumuladoMulta)+'</span></div>';}
  if(isDominial) {
    var descInden = (fontesInden.length === 0) ? 'Indenização por ocupação ilícita (Desconsiderada)' : 'Indenização por ocupação ilícita';
    htmlT+='<div class="result-row"><span class="lbl">'+descInden+'</span><span class="val" style="color:#854f0b">'+fmt(totalInden)+'</span></div>';
  }
  if(!temMulta&&!isDominial) htmlT+='<div class="result-row"><span class="lbl">Multa / Indenização</span><span class="val">Não aplicável</span></div>';
  document.getElementById('res_linhas_total').innerHTML=htmlT;
  document.getElementById('res_grand_total').textContent=fmt(grandTotal);

  var passos=[];
  if(temMulta){passos.push('Lavrar o Auto de Infração com autoria, materialidade e multa mensal calculada (Art. 29 – IN 23/2020).');passos.push('Notificar o embargo e intimar o autuado a regularizar em 30 dias (Art. 17, §3º).');passos.push('Emitir DARF mensal. Após 30 dias sem pagamento, incluir no CADIN; após mais 30 dias, inscrever na DAU (Art. 48).');}
  if(isDominial && fontesInden.length > 0){passos.push('Notificar a desocupação. Se não atendida, encaminhar à AGU pedido de reintegração em 15 dias (Art. 34, VIII).');passos.push('Emitir DARF anual de indenização até a desocupação efetiva, mesmo durante recurso ou ação judicial (Art. 20, §1º).');}
  passos.push('Registrar documentação fotográfica, georreferenciamento e relatório de vistoria (Art. 30 – IN 23/2020).');
  var htmlP='';passos.forEach(function(p){htmlP+='<li>'+p+'</li>';});
  document.getElementById('res_passos').innerHTML=htmlP;

  dadosCalculo={
    processo:document.getElementById('num_processo').value||'Não informado',
    dataFisc:fmtDate(document.getElementById('data_fisc').value)||'Não informada',
    dataNotific:fmtDate(document.getElementById('data_notific').value)||'Não informada',
    endereco:document.getElementById('endereco').value||'Não informado',
    autuado:document.getElementById('autuado').value||'Não identificado',
    tipoLabel:tipo.value==='dominial'?'Dominial':tipo.value==='uso_comum'?'Uso comum do povo':'Uso especial',
    linhas:linhas,valorM2:valorM2,meses:meses,areaTotal:areaTotal,
    totalMensalMulta:totalMensalMulta,totalAcumuladoMulta:totalAcumuladoMulta,
    temMulta:temMulta,somenteOcupacao:somenteOcupacao,isDominial:isDominial,
    fontesInden:fontesInden, detalhesInden:detalhesInden, aniversarios:aniversarios,
    totalInden:totalInden,grandTotal:grandTotal,passos:passos
  };
  document.getElementById('resultado').style.display='block';
  document.getElementById('resultado').scrollIntoView({behavior:'smooth',block:'start'});
}

function limpar(){
  document.querySelectorAll('input[type=checkbox]').forEach(function(c){c.checked=false;});
  document.querySelectorAll('input[type=radio]').forEach(function(r){r.checked=false;});
  ['num_processo','endereco','autuado','pvg_inicio','area_construcao','ext_cerca','ext_muro','area_equip','area_desmat','proj_area'].forEach(function(id){var el=document.getElementById(id);if(el) el.value='';});
  document.getElementById('data_fisc').value='';
  document.getElementById('data_notific').value='';
  document.getElementById('valor_m2').value='124.11';
  document.getElementById('meses_infracao').value='1';
  document.getElementById('pvg_qtd').value='1';
  ['construcao','cerca','muro','equipamento','desmatamento'].forEach(function(c){document.getElementById('sub_'+c).classList.add('hidden');});
  document.getElementById('bloco_indenizacao').classList.add('hidden');
  
  document.getElementById('chk_inden_simples').checked = true;
  document.getElementById('chk_inden_sec5').checked = false;
  document.getElementById('chk_inden_sec6').checked = false;
  
  gerarAniversarios();
  atualizarFonteInden();
  document.getElementById('pvg_preview').style.display='none';
  document.getElementById('resultado').style.display='none';
  
  dadosCalculo={};
  window.scrollTo({top:0,behavior:'smooth'});
}

/* ══════════════════════════════════════════════════
   SEÇÃO 5 — CORREÇÃO MONETÁRIA BCB
══════════════════════════════════════════════════ */
function gerarPeriodos(){
  var ini=document.getElementById('cm_inicio').value;
  var fim=document.getElementById('cm_fim').value;
  var notific=document.getElementById('data_notific').value;
  var dataCalcEl=document.getElementById('cm_data_calc');
  if(!dataCalcEl.value){dataCalcEl.value=toISO(new Date());}
  var dataRefEl=document.getElementById('cm_data_ref');
  if(dataRefEl && !dataRefEl.value){dataRefEl.value=dataCalcEl.value.substring(0,7);}
  var dataCalc=document.getElementById('cm_data_calc').value;
  if(!ini){alert('Informe a data de início da ocupação.');return;}
  if(!notific){alert('A data de notificação do autuado é obrigatória.');return;}
  var dI=parseLocalDate(ini);
  var dF=fim?Math.min(parseLocalDate(fim),parseLocalDate(dataCalc)):parseLocalDate(dataCalc);
  if(dF<=dI){alert('A data de fim deve ser posterior ao início.');return;}

  var dNot=parseLocalDate(notific);
  var dataCorte=new Date(dNot); dataCorte.setFullYear(dataCorte.getFullYear()-5);

  cmPeriodos=[];
  var n=1;
  var ini0 = dataCorte > dI ? new Date(dataCorte) : new Date(dI);
  var aniv = new Date(dI);
  aniv = addOneYear(aniv);
  while(aniv <= ini0){
    aniv = addOneYear(aniv);
  }
  var prevFim = aniv;
  while(ini0 < dF){
    var cur = new Date(ini0);
    var fim = new Date(prevFim);
    if(fim > dF) fim = new Date(dF);
    var days = Math.round((fim - cur)/86400000);
    var full = (days >= 364);
    cmPeriodos.push({num:n,ini:toISO(cur),fim:toISO(fim),anoBase:cur.getFullYear(),area:0,pvg:0,vdp:0,days:days,full:full});
    n++;
    if(prevFim >= dF) break;
    var nextIni = new Date(prevFim);
    nextIni.setDate(nextIni.getDate()+1);
    if(nextIni >= dF) break;
    ini0 = nextIni;
    prevFim = addOneYear(prevFim);
  }
  renderInputTable();
  document.getElementById('cm_tabela_input').classList.remove('hidden');
  document.getElementById('cm_resultado').classList.add('hidden');
  document.getElementById('cm_errors').classList.add('hidden');
}

function verificarFonteCM(i){
  var vdp=document.getElementById('cm_vdp_'+i);
  var area=document.getElementById('cm_area_'+i);
  var pvg=document.getElementById('cm_pvg_'+i);
  if(!vdp||!area||!pvg) return;
  var temVDP=parseFloat(vdp.value)>0;
  var temArea=parseFloat(area.value)>0;
  var temPVG=parseFloat(pvg.value)>0;
  if(temVDP){
    area.value='';
    pvg.value='';
  } else if(temArea || temPVG){
    vdp.value='';
  }
}

function propagarParaBaixo(prefix, idx){
  var el=document.getElementById(prefix+idx);
  if(!el) return;
  var v=el.value;
  for(var i=idx+1;i<cmPeriodos.length;i++){
    var d=document.getElementById(prefix+i);
    if(d) d.value=v;
  }
  for(var i=idx;i<cmPeriodos.length;i++){
    verificarFonteCM(i);
  }
}

function renderInputTable(){
  var tbody=document.getElementById('cm_ptbody');
  tbody.innerHTML='';
  cmPeriodos.forEach(function(p,i){
    var tr=document.createElement('tr');
    var fracTag='';
    tr.innerHTML=
      '<td style="font-weight:700">'+p.num+'</td>'+
      '<td style="font-size:0.76rem;white-space:nowrap">'+fmtDate(p.ini)+'<br>'+fmtDate(p.fim)+fracTag+'</td>'+
      '<td><input type="number" id="cm_ano_'+i+'" class="cm-input" min="1950" max="2099" value="'+p.anoBase+'" style="width:60px;text-align:center"></td>'+
      '<td><input type="number" id="cm_vdp_'+i+'" class="cm-input" step="0.01" min="0" placeholder="ou VDP" style="width:100px;text-align:right" oninput="propagarParaBaixo(\'cm_vdp_\','+i+')" value="'+(p.vdp||'')+'"></td>'+
      '<td><input type="number" id="cm_area_'+i+'" class="cm-input" step="0.01" min="0" placeholder="m²" style="width:85px;text-align:right" oninput="propagarParaBaixo(\'cm_area_\','+i+')" value="'+(p.area||'')+'"></td>'+
      '<td><input type="number" id="cm_pvg_'+i+'" class="cm-input" step="0.01" min="0" placeholder="R$/m²" style="width:100px;text-align:right" oninput="propagarParaBaixo(\'cm_pvg_\','+i+')" value="'+(p.pvg||'')+'"></td>'+
      '<td><button onclick="removerPeriodo('+i+')" title="Remover período" style="background:none;border:1px solid #f09595;color:#a32d2d;cursor:pointer;border-radius:4px;padding:2px 8px;font-size:0.82rem">×</button></td>';
    tbody.appendChild(tr);
    verificarFonteCM(i);
  });
}

function removerPeriodo(idx){
  cmPeriodos.splice(idx,1);
  cmPeriodos.forEach(function(p,i){p.num=i+1;});
  renderInputTable();
}

function adicionarPeriodo(){
  coletarPeriodos();
  var last=cmPeriodos[cmPeriodos.length-1];
  var newIni=last?last.fim:toISO(new Date());
  var d=parseLocalDate(newIni);
  var dNext=addOneYear(d);
  cmPeriodos.push({num:cmPeriodos.length+1,ini:newIni,fim:toISO(dNext),anoBase:d.getFullYear(),area:(last?last.area:0),pvg:(last?last.pvg:0),vdp:(last?last.vdp:0),days:365,full:true});
  renderInputTable();
}

function coletarPeriodos(){
  var ok=true;
  cmPeriodos.forEach(function(p,i){
    var ano=parseInt(document.getElementById('cm_ano_'+i).value)||0;
    var area=parseFloat(document.getElementById('cm_area_'+i).value)||0;
    var vdp=parseFloat(document.getElementById('cm_vdp_'+i).value)||0;
    var pvg=parseFloat(document.getElementById('cm_pvg_'+i).value)||0;
    var temFonte=(vdp>0)||(pvg>0 && area>0);
    if(!ano||!temFonte){ok=false;return;}
    p.anoBase=ano; p.area=area; p.vdp=vdp; p.pvg=pvg;
  });
  return ok;
}

async function calcularCorrecao(){
  if(!coletarPeriodos()){alert('Preencha o Ano Base e, para cada período, o VDP ou a Área e a PVG/m².');return;}
  var area=0;
  var series=document.getElementById('cm_indice').value;
  var dataRef=document.getElementById('cm_data_ref').value;
  if(!dataRef){alert('Informe a data de referência para correção.');return;}
  var parts=dataRef.split('-');
  var refAno=parseInt(parts[0]), refMes=parseInt(parts[1]);

  var selEl=document.getElementById('cm_indice');
  var indLabel=selEl.options[selEl.selectedIndex].text.split('–')[0].trim();

  document.getElementById('cm_loading').classList.remove('hidden');
  document.getElementById('cm_resultado').classList.add('hidden');
  document.getElementById('cm_errors').classList.add('hidden');

  var results=[], erros=[], dataFinalCorrecaoDisplay=null;

  for(var i=0;i<cmPeriodos.length;i++){
    var p=cmPeriodos[i];
    document.getElementById('cm_loading_msg').textContent='Buscando '+indLabel+' – Período '+p.num+'/'+cmPeriodos.length+' (Jan/'+p.anoBase+' → '+String(refMes).padStart(2,'0')+'/'+refAno+')...';
    try{
      var corr=await fetchBCBCorrecao(series, p.anoBase, refAno, refMes);
      if(corr.itens && corr.itens.length>0){
        var partes=corr.itens[corr.itens.length-1].data.split('/');
        dataFinalCorrecaoDisplay=partes[1]+'/'+partes[2];
      }
      results.push({num:p.num,ini:p.ini,fim:p.fim,anoBase:p.anoBase,area:p.area,vdp:p.vdp,pvg:p.pvg,fator:corr.fator,meses:corr.meses,itens:corr.itens,days:p.days,full:p.full,errored:false});
    }catch(e){
      erros.push('Período '+p.num+': '+e.message);
      results.push({num:p.num,ini:p.ini,fim:p.fim,anoBase:p.anoBase,area:p.area,vdp:p.vdp,pvg:p.pvg,errored:true,errorMsg:e.message,full:p.full,days:p.days});
    }
  }

  document.getElementById('cm_loading').classList.add('hidden');

  if(erros.length>0){
    document.getElementById('cm_errors').textContent='⚠️ '+erros.join(' | ');
    document.getElementById('cm_errors').classList.remove('hidden');
  }

  dadosCorrecao={results:results,area:area,indiceLabel:indLabel,series:series,dataRef:dataRef,refAno:refAno,refMes:refMes,totalVdp:0};
  renderResultadosCM();
  if(results.length>0){
    setTimeout(function(){
      var refMsg=String(refMes).padStart(2,'0')+'/'+refAno;
      var msg='Cálculo de indenização concluído.\nA correção monetária pelo '+indLabel+' foi aplicada até '+(dataFinalCorrecaoDisplay||refMsg);
      if(dataFinalCorrecaoDisplay && dataFinalCorrecaoDisplay!==refMsg){
        msg+=', último mês com dados consolidados disponíveis no BCB.';
      } else {
        msg+='.';
      }
      alert(msg);
    },100);
  }
}

async function fetchBCBCorrecao(series, anoBase, refAno, refMes){
  var dIni='01/01/'+anoBase;
  var lastDay=new Date(refAno, refMes, 0).getDate();
  var dFim=String(lastDay).padStart(2,'0')+'/'+String(refMes).padStart(2,'0')+'/'+refAno;
  var url='https://api.bcb.gov.br/dados/serie/bcdata.sgs.'+series+'/dados?formato=json&dataInicial='+encodeURIComponent(dIni)+'&dataFinal='+encodeURIComponent(dFim);
  var resp=await fetch(url);
  if(!resp.ok) throw new Error('BCB retornou HTTP '+resp.status+'. Verifique as datas.');
  var dados=await resp.json();
  if(!Array.isArray(dados)||dados.length===0) throw new Error('Sem dados para esse período.');
  var fator=1;
  dados.forEach(function(item){
    var taxa=parseFloat(String(item.valor).replace(',','.'));
    if(!isNaN(taxa)) fator*=(1+taxa/100);
  });
  return {fator:fator, meses:dados.length, itens:dados};
}

function renderResultadosCM(){
  var d=dadosCorrecao;
  var tbody=document.getElementById('cm_rtbody');
  tbody.innerHTML='';
  var fracNotas=[];
  var novoTotal=0;

  d.results.forEach(function(r, i){
    var tr=document.createElement('tr');
    if(r.errored){
      tr.innerHTML='<td>'+r.num+'</td><td style="font-size:0.74rem">'+fmtDate(r.ini)+'<br>'+fmtDate(r.fim)+'</td><td>'+r.anoBase+'</td><td colspan="5" style="color:#a32d2d;font-size:0.74rem;text-align:left;padding-left:8px">Erro: '+r.errorMsg+'</td>';
    }else{
      var anoLabel=r.anoBase+(r.full?'':'*');
      if(!r.full) fracNotas.push(r);

      var areaUsar=(r.area>0?r.area:d.area)||0;
      var fator=(r.fator||1);
      var fatorExibido = r.fator ? fmtN(r.fator,6) : 'Não aplicado';
      var valBaseTxt, valAtualizadoTxt, valorTerreno, vdp;

      if(r.vdp>0){
        var base=r.vdp*fator;
        valorTerreno=base;
        vdp=valorTerreno*0.10;
        valBaseTxt=fmt(r.vdp);
        valAtualizadoTxt=areaUsar>0?fmtN(base/areaUsar,2):'—';
      } else {
        var baseP=r.pvg*fator;
        valorTerreno=baseP*areaUsar;
        vdp=valorTerreno*0.10;
        valBaseTxt=fmtN(r.pvg,2);
        valAtualizadoTxt=fmtN(baseP,2);
      }
      novoTotal += vdp;

      tr.innerHTML=
        '<td><strong>'+r.num+'</strong></td>'+
        '<td style="font-size:0.74rem;white-space:nowrap">'+fmtDate(r.ini)+'<br>'+fmtDate(r.fim)+'</td>'+
        '<td>'+anoLabel+'</td>'+
        '<td class="r">'+valBaseTxt+'</td>'+
        '<td class="r" style="font-size:0.72rem;color:#555">'+fatorExibido+'</td>'+
        '<td class="r">'+valAtualizadoTxt+'</td>'+
        '<td class="r">'+fmt(valorTerreno)+'</td>'+
        '<td class="r bold" style="color:#085041">'+fmt(vdp)+'</td>';
    }
    tbody.appendChild(tr);
  });

  d.totalVdp = novoTotal;
  document.getElementById('cm_total_vdp').textContent=fmt(novoTotal);

  var nota='';
  fracNotas.forEach(function(r){
    nota+='* Período '+r.num+' com '+r.days+' dias (inferior a 1 ano). Conforme art. 10, par. único da Lei nº 9.636/1998 e art. 19, §2º, da IN SPU/MGI nº 304/2026, a indenização é devida por "ano ou fração de ano" — qualquer fração equivale ao período anual inteiro. O valor de 10% do VDP foi aplicado integralmente.\n';
  });
  var notaEl=document.getElementById('cm_nota');
  if(nota){notaEl.textContent=nota.trim();notaEl.classList.remove('hidden');}
  else notaEl.classList.add('hidden');

  var p=d.dataRef.split('-');
  document.getElementById('cm_subtitulo').textContent=
    'Índice: '+d.indiceLabel+'  |  Data de referência: '+p[1]+'/'+p[0]+'  |  Fonte: BCB – Banco Central do Brasil';

  document.getElementById('cm_resultado').classList.remove('hidden');
  document.getElementById('cm_resultado').scrollIntoView({behavior:'smooth',block:'start'});
}



/* ══════════════════════════════════════════════════
   SEÇÃO 6 — CÁLCULO DE DESCAPITALIZAÇÃO / CAPITALIZAÇÃO
══════════════════════════════════════════════════ */
async function fetchBCBExato(series, mIni, yIni, mFim, yFim){
  var dIni = '01/' + String(mIni).padStart(2,'0') + '/' + yIni;
  var lastDay = new Date(yFim, mFim, 0).getDate();
  var dFim = String(lastDay).padStart(2,'0') + '/' + String(mFim).padStart(2,'0') + '/' + yFim;
  
  var url='https://api.bcb.gov.br/dados/serie/bcdata.sgs.'+series+'/dados?formato=json&dataInicial='+encodeURIComponent(dIni)+'&dataFinal='+encodeURIComponent(dFim);
  var resp=await fetch(url);
  if(!resp.ok) throw new Error('Falha BCB ('+resp.status+').');
  var dados=await resp.json();
  if(!Array.isArray(dados)||dados.length===0) throw new Error('Sem índice disponível no BCB.');
  var fator=1;
  dados.forEach(function(item){
    var taxa=parseFloat(String(item.valor).replace(',','.'));
    if(!isNaN(taxa)) fator*=(1+taxa/100);
  });
  return {fator:fator, dtStr: String(mIni).padStart(2,'0')+'/'+yIni + ' a ' + String(mFim).padStart(2,'0')+'/'+yFim};
}

async function calcularProjecao(){
  var valBase = parseFloat(document.getElementById('proj_val_base').value) || 0;
  var dataBase = document.getElementById('proj_data_base').value;
  var area = parseFloat(document.getElementById('proj_area').value) || 0;
  var series = document.getElementById('proj_indice').value;
  var tipo = document.getElementById('proj_tipo').value;
  var anos = parseInt(document.getElementById('proj_anos').value) || 0;

  if(valBase <= 0){ alert("Informe um Valor R$/m² Conhecido válido."); return; }
  if(!dataBase){ alert("Informe a Data (Mês/Ano) do Valor Conhecido."); return; }
  if(area <= 0){ alert("Informe a Área do Imóvel para calcular os 10% do VDP."); return; }
  if(anos < 1 || anos > 5){ alert("O período de projeção deve ser entre 1 e 5 anos devido à período exigível legal."); return; }

  var parts = dataBase.split('-');
  var bAno = parseInt(parts[0]), bMes = parseInt(parts[1]);

  var selEl = document.getElementById('proj_indice');
  var indLabel = selEl.options[selEl.selectedIndex].text.split('–')[0].trim();

  document.getElementById('proj_loading').classList.remove('hidden');
  document.getElementById('proj_resultado').classList.add('hidden');
  document.getElementById('proj_errors').classList.add('hidden');

  var erros = [];
  var resArr = []; 

  for(var i = 1; i <= anos; i++){
    var tAno = tipo === 'descapitalizar' ? (bAno - i) : (bAno + i);
    document.getElementById('proj_loading_msg').textContent = 'Buscando '+indLabel+' para projeção do ano '+tAno+'...';
    
    try {
      var corr;
      var valProjetado = 0;
      var strOperacao = "";

      if(tipo === 'descapitalizar'){
        var targetM = bMes; 
        corr = await fetchBCBExato(series, targetM, tAno, bMes, bAno);
        valProjetado = valBase / corr.fator;
        strOperacao = 'Divisão (÷)';
      } else {
        corr = await fetchBCBExato(series, bMes, bAno, bMes, tAno);
        valProjetado = valBase * corr.fator;
        strOperacao = 'Multiplicação (×)';
      }

      resArr.push({
        alvo: String(bMes).padStart(2,'0')+'/'+tAno,
        base: valBase,
        dtStr: corr.dtStr,
        fator: corr.fator,
        op: strOperacao,
        proj: valProjetado
      });

    } catch(e) {
      erros.push('Ano alvo '+tAno+': '+e.message);
    }
  }

  document.getElementById('proj_loading').classList.add('hidden');

  if(erros.length > 0){
    document.getElementById('proj_errors').textContent = '⚠️ '+erros.join(' | ');
    document.getElementById('proj_errors').classList.remove('hidden');
  }

  var acaoStr = tipo==='descapitalizar'?'Descapitalização':'Capitalização';
  document.getElementById('proj_subtitulo').textContent = 
    'Base: '+fmt(valBase)+' ('+String(bMes).padStart(2,'0')+'/'+bAno+')  |  Área: '+fmtN(area)+' m²  |  Ação: '+ acaoStr;

  dadosProjecao = {
    valBase: fmt(valBase),
    dataBase: String(bMes).padStart(2,'0')+'/'+bAno,
    area: area,
    indiceLabel: indLabel,
    acao: acaoStr,
    results: resArr,
    totalVdpNum: 0,
    totalVdpStr: ''
  };

  renderResultadosProj();
}

function renderResultadosProj(){
  var d = dadosProjecao;
  var tbody = document.getElementById('proj_rtbody');
  tbody.innerHTML = '';
  var novoTotal = 0;
  
  d.results.forEach(function(r, i){
    var fatorExibido = r.fator ? fmtN(r.fator,6) : 'Não aplicado';
    var valProjetado = r.proj;
    var valorTerreno = valProjetado * d.area;
    var vdp = valorTerreno * 0.10;
    novoTotal += vdp;

    var tr = document.createElement('tr');
    tr.innerHTML = 
      '<td><strong>'+r.alvo+'</strong></td>'+
      '<td class="r">'+fmt(r.base)+'</td>'+
      '<td style="font-size:0.72rem">'+r.dtStr+'</td>'+
      '<td class="r" style="color:#555">'+fatorExibido+'</td>'+
      '<td style="font-size:0.76rem">'+(r.op||'—')+'</td>'+
      '<td class="r bold" style="color:#085041">'+fmtN(valProjetado,2)+'</td>'+
      '<td class="r">'+fmt(valorTerreno)+'</td>'+
      '<td class="r bold" style="color:#085041">'+fmt(vdp)+'</td>';
    tbody.appendChild(tr);
  });
  
  d.totalVdpNum = novoTotal;
  d.totalVdpStr = fmt(novoTotal);
  document.getElementById('proj_total_vdp').textContent = d.totalVdpStr;

  document.getElementById('proj_resultado').classList.remove('hidden');
  document.getElementById('proj_resultado').scrollIntoView({behavior:'smooth',block:'start'});
}


/* ══════════════════════════════════════════════════
   PDF – CALCULADORA PRINCIPAL E PDF BCB
══════════════════════════════════════════════════ */
function gerarPDF(){
  if(!dadosCalculo.tipoLabel){alert('Realize o cálculo da Seção 4 antes de gerar o PDF principal.');return;}
  var d=dadosCalculo;
  var doc=new window.jspdf.jsPDF({orientation:'portrait',unit:'mm',format:'a4'});
  var PW=210,ML=14,MR=14,CW=PW-ML-MR,FOOTER_Y=282,MAX_Y=274,y=0;
  var C={cinzaEsc:[44,44,42],cinzaMed:[136,135,128],verde:[15,110,86],verdeClaro:[225,245,238],verm:[163,45,45],vermClaro:[252,235,235],amar:[133,79,11],amarClaro:[250,238,218],azul:[12,68,124],azulClaro:[230,241,251],fundo:[244,243,239]};

  function rect(x,ry,w,h,cor){doc.setFillColor(cor[0],cor[1],cor[2]);doc.rect(x,ry,w,h,'F');}
  function drawLine(ly){doc.setDrawColor(200,198,192);doc.setLineWidth(0.2);doc.line(ML,ly,PW-MR,ly);}
  function T(s,x,ty,sz,bold,cor){if(!s)return;cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty);}
  function TR(s,x,ty,sz,bold,cor){if(!s)return;cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty,{align:'right'});}
  function TW(s,x,ty,maxW,sz,bold,cor){cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);var ls=doc.splitTextToSize(String(s),maxW);doc.text(ls,x,ty);return ls.length*(sz||9)*0.353+1;}
  function checkPage(n){if(y+(n||12)>MAX_Y){doc.addPage();y=16;}}
  function secHdr(title,cor,corTxt){checkPage(12);rect(ML,y,CW,7,cor||C.fundo);T(title,ML+2,y+5,8,true,corTxt||C.cinzaEsc);y+=9;}
  function kvSplit(label,valor,cor){checkPage(7);T(label+':',ML+2,y,8,false,C.cinzaMed);var ls=doc.splitTextToSize(String(valor),CW-48);doc.setFontSize(8);doc.setFont('helvetica','normal');doc.setTextColor((cor||C.cinzaEsc)[0],(cor||C.cinzaEsc)[1],(cor||C.cinzaEsc)[2]);doc.text(ls,ML+47,y);y+=ls.length*4.5+1;}
  function kv(label,valor,corVal){checkPage(7);T(label+':',ML+2,y,8,false,C.cinzaMed);TR(valor,PW-MR,y,8,true,corVal||C.cinzaEsc);y+=5.5;}

  var hoje=new Date();
  var dg=(hoje.getDate()<10?'0':'')+hoje.getDate()+'/'+(hoje.getMonth()<9?'0':'')+(hoje.getMonth()+1)+'/'+hoje.getFullYear();

  rect(0,0,PW,30,C.verdeClaro);rect(0,0,4,30,C.verde);
  T('SECRETARIA DO PATRIMÔNIO DA UNIÃO',ML+1,7,7.5,true,C.verde);
  T('Ministério da Gestão e da Inovação em Serviços Públicos',ML+1,12,7,false,C.verde);
  T('MEMÓRIA DE CÁLCULO – AUTO DE INFRAÇÃO PATRIMONIAL',ML+1,20,11,true,C.cinzaEsc);
  T('IN/SPU nº 23/2020  |  Dec.-Lei nº 2.398/1987  |  Portaria SPU/MGI nº 249/2026',ML+1,26,7,false,C.cinzaMed);
  TR('Gerado em: '+dg,PW-MR,7,7,false,C.cinzaMed);
  y=35;

  secHdr('1. DADOS DA FISCALIZAÇÃO');
  kvSplit('Processo / Auto',d.processo);kvSplit('Data da fiscalização',d.dataFisc);kvSplit('Data da notificação do autuado',d.dataNotific);kvSplit('Localização do imóvel',d.endereco);kvSplit('Autuado / Responsável',d.autuado);kvSplit('Tipo de imóvel',d.tipoLabel);
  y+=2;drawLine(y);y+=5;

  if(d.temMulta){
    checkPage(15);secHdr('2. CÁLCULO DA MULTA POR INFRAÇÃO PATRIMONIAL  (Art. 17 – IN/SPU nº 23/2020)',C.vermClaro,C.verm);
    T('Valor da multa vigente – Portaria SPU/MGI nº 249/2026:',ML+2,y,8,false,C.cinzaMed);TR('R$ '+fmtN(d.valorM2)+' / m²',PW-MR,y,8,true,C.cinzaEsc);y+=6;
    var tH=[['Infração / Item','Memória do cálculo','Área (m²)','Multa mensal (R$)']];
    var tB=d.linhas.map(function(l){return[l.desc,l.mem+' × R$ '+fmtN(d.valorM2)+'/m²',fmtN(l.area,2),fmt(l.area*d.valorM2)];});
    if(d.linhas.length>1) tB.push(['TOTAL','',fmtN(d.areaTotal,2),fmt(d.totalMensalMulta)]);
    doc.autoTable({startY:y,head:tH,body:tB,margin:{left:ML,right:MR},tableWidth:CW,headStyles:{fillColor:C.vermClaro,textColor:C.verm,fontStyle:'bold',fontSize:7.5,cellPadding:2},bodyStyles:{fontSize:7.5,textColor:C.cinzaEsc,cellPadding:2},columnStyles:{0:{cellWidth:44},1:{cellWidth:88},2:{cellWidth:20,halign:'right'},3:{cellWidth:30,halign:'right',fontStyle:'bold'}},alternateRowStyles:{fillColor:[250,249,247]},didParseCell:function(data){if(d.linhas.length>1&&data.row.index===d.linhas.length){data.cell.styles.fontStyle='bold';data.cell.styles.fillColor=C.vermClaro;data.cell.styles.textColor=C.verm;}}});
    y=doc.lastAutoTable.finalY+4;
    checkPage(28);var bw=(CW-4)/2;
    rect(ML,y,bw,18,C.vermClaro);T('MULTA MENSAL',ML+3,y+5,6.5,true,C.verm);T(fmt(d.totalMensalMulta),ML+3,y+12,10,true,C.verm);T('por mês enquanto a infração persistir',ML+3,y+17,6,false,C.cinzaMed);
    rect(ML+bw+4,y,bw,18,C.vermClaro);T('TOTAL ACUMULADO ('+d.meses+(d.meses===1?' mês':' meses')+')',ML+bw+7,y+5,6.5,true,C.verm);T(fmt(d.totalAcumuladoMulta),ML+bw+7,y+12,10,true,C.verm);T('multa mensal × meses acumulados',ML+bw+7,y+17,6,false,C.cinzaMed);
    y+=22;checkPage(10);rect(ML,y,CW,9,C.fundo);T('Fórmula:',ML+2,y+4,7,true,C.cinzaMed);T(fmtN(d.areaTotal,2)+' m²  ×  R$ '+fmtN(d.valorM2)+'/m²  ×  '+d.meses+' mês(es)  =  '+fmt(d.totalAcumuladoMulta),ML+26,y+4,7.5,true,C.cinzaEsc);T('Base legal: Art. 6º, §§4º-9º Dec.-Lei 2.398/87; Art. 17 IN/SPU 23/2020; Portaria SPU/MGI nº 249/2026',ML+2,y+8,6.5,false,C.cinzaMed);
    y+=13;drawLine(y);y+=5;
  }

  if(d.isDominial){
    checkPage(15);secHdr('3. INDENIZAÇÃO POR OCUPAÇÃO ILÍCITA  (Art. 20 – IN/SPU nº 23/2020  |  Art. 10 – Lei nº 9.636/1998)',C.amarClaro,C.amar);
    var tHI=[['Parâmetro / Origem','Memória / Valor']];var tBI=[];
    
    if(d.fontesInden.length === 0){
      tBI.push(['Opção selecionada', 'Indenização desconsiderada conforme seleção.']);
      tBI.push(['TOTAL DA INDENIZAÇÃO', 'R$ 0,00']);
    } else {
      if(d.fontesInden.includes('simples')){
        tBI.push([{content:'▶ Origem: Cálculo Simples por Aniversários', colSpan:2, styles:{fontStyle:'bold', fillColor:[250,238,218]}}]);
        (d.aniversarios||[]).forEach(function(per){
          tBI.push(['Ano '+per.num+' ('+formatDateBR(per.ini)+' a '+formatDateBR(per.fim)+')', fmt(per.inden)]);
          if(per.vdp>0){
            tBI.push(['   VDP informado × 10%', fmt(per.vdp)+' × 10%']);
          } else {
            tBI.push(['   '+fmtN(per.area,2)+' m² × '+fmt(per.pvgM2)+'/m²', fmt(per.base)]);
          }
        });
        tBI.push(['Subtotal (Cálculo Simples)',fmt(d.detalhesInden.simples)]);
      }
      if(d.fontesInden.includes('sec5')){
        tBI.push([{content:'▶ Origem: Importado da Seção 5 (Correção Monetária BCB)', colSpan:2, styles:{fontStyle:'bold', fillColor:[250,238,218]}}]);
        tBI.push(['Períodos Apurados', d.detalhesInden.anosSec5]);
        tBI.push(['Subtotal (Seção 5)', fmt(d.detalhesInden.sec5)]);
      }
      if(d.fontesInden.includes('sec6')){
        tBI.push([{content:'▶ Origem: Importado da Seção 6 (Capitalização / Descapitalização)', colSpan:2, styles:{fontStyle:'bold', fillColor:[250,238,218]}}]);
        tBI.push(['Períodos Apurados', d.detalhesInden.anosSec6]);
        tBI.push(['Subtotal (Seção 6)', fmt(d.detalhesInden.sec6)]);
      }
      tBI.push([{content:'TOTAL GERAL DA INDENIZAÇÃO', styles:{fontStyle:'bold'}}, {content:fmt(d.totalInden), styles:{fontStyle:'bold'}}]);
    }

    var lastI=tBI.length-1;
    doc.autoTable({startY:y,head:tHI,body:tBI,margin:{left:ML,right:MR},tableWidth:CW,headStyles:{fillColor:C.amarClaro,textColor:C.amar,fontStyle:'bold',fontSize:7.5,cellPadding:2},bodyStyles:{fontSize:7.5,textColor:C.cinzaEsc,cellPadding:2},columnStyles:{0:{cellWidth:82},1:{cellWidth:100}},didParseCell:function(data){if(data.row.index===lastI){data.cell.styles.fontStyle='bold';data.cell.styles.fillColor=C.amarClaro;data.cell.styles.textColor=C.amar;}}});
    y=doc.lastAutoTable.finalY+4;
    
    if(d.fontesInden.length > 0){
      checkPage(20);rect(ML,y,CW,16,C.amarClaro);T('TOTAL DA INDENIZAÇÃO',ML+3,y+5.5,7.5,true,C.amar);TR(fmt(d.totalInden),PW-MR-2,y+12,14,true,C.amar);T('Soma das origens apuradas. Período exigível: 5 anos (Art. 10, Lei 9.636/98; Art. 20, IN/SPU 23/2020)',ML+3,y+15.5,6,false,C.cinzaMed);y+=20;
    }
    
    if(d.fontesInden.includes('simples')) {
      checkPage(10);rect(ML,y,CW,9,C.fundo);T('Fórmula Cálc. Simples:',ML+2,y+4,7,true,C.cinzaMed);
      var fStr='Soma dos 10% do VDP de '+d.detalhesInden.anosSimples+' aniversário(s) = '+fmt(d.detalhesInden.simples);
      T(fStr,ML+34,y+4,7.5,true,C.cinzaEsc);T('Qualquer fração de ano equivale a um período anual inteiro.',ML+2,y+8,6.5,false,C.cinzaMed);y+=13;
    }
    drawLine(y);y+=5;
  }

  checkPage(38);secHdr('4. RESUMO CONSOLIDADO',C.verdeClaro,C.verde);
  if(d.temMulta){kv('Multa mensal (recorrente)',fmt(d.totalMensalMulta)+'/mês',C.verm);kv('Multa acumulada ('+d.meses+(d.meses===1?' mês':' meses')+')',fmt(d.totalAcumuladoMulta),C.verm);}
  if(d.isDominial) {
    var lbl = d.fontesInden.length === 0 ? 'Indenização por ocupação ilícita (Desconsiderada)' : 'Indenização por ocupação ilícita';
    kv(lbl,fmt(d.totalInden),C.amar);
  }
  if(!d.temMulta&&!d.isDominial){T('Nenhuma multa ou indenização aplicável.',ML+2,y,8,false,C.cinzaMed);y+=6;}
  checkPage(14);drawLine(y);y+=4;rect(ML,y,CW,14,C.verdeClaro);T('TOTAL GERAL DO DÉBITO (ESTIMADO)',ML+3,y+5.5,7.5,true,C.verde);TR(fmt(d.grandTotal),PW-MR-2,y+12,14,true,C.verde);y+=18;
  checkPage(15);drawLine(y);y+=4;secHdr('5. PRÓXIMOS PASSOS RECOMENDADOS',[240,239,236],C.cinzaEsc);
  d.passos.forEach(function(p,i){var txt='  '+(i+1)+'.  '+p;var ls=doc.splitTextToSize(txt,CW-4);var needed=ls.length*4.2+3;checkPage(needed+4);doc.setFontSize(8);doc.setFont('helvetica','normal');doc.setTextColor(C.cinzaEsc[0],C.cinzaEsc[1],C.cinzaEsc[2]);doc.text(ls,ML+2,y);y+=needed;});y+=2;
  checkPage(15);drawLine(y);y+=4;secHdr('6. FUNDAMENTAÇÃO LEGAL',C.azulClaro,C.azul);
  ['Decreto-Lei nº 9.760/1946 – Bens imóveis da União.','Decreto-Lei nº 2.398/1987, Art. 6º (Lei nº 13.139/2015) – Infrações e sanções.','Lei nº 9.636/1998, Arts. 10 e 11 – Ocupação irregular e indenização.','Lei nº 9.784/1999 – Processo administrativo federal.','IN/SPU nº 23/2020 – Fiscalização dos imóveis da União.','Portaria SPU/MGI nº 249, de 09 de janeiro de 2026 – Multa por m²: R$ 124,11 (INPC/IBGE).'].forEach(function(r){var ls=doc.splitTextToSize('•  '+r,CW-4);var needed=ls.length*4.2+2;checkPage(needed+3);doc.setFontSize(7.5);doc.setFont('helvetica','normal');doc.setTextColor(C.cinzaEsc[0],C.cinzaEsc[1],C.cinzaEsc[2]);doc.text(ls,ML+2,y);y+=needed;});

  var nPags=doc.internal.getNumberOfPages();
  for(var pg=1;pg<=nPags;pg++){doc.setPage(pg);rect(0,FOOTER_Y,PW,15,C.verdeClaro);doc.setFontSize(7);doc.setFont('helvetica','bold');doc.setTextColor(C.verde[0],C.verde[1],C.verde[2]);doc.text('SPU/MGI  –  Memória de Cálculo  |  Gerado em: '+dg+'  |  Pág. '+pg+'/'+nPags,ML,FOOTER_Y+5);doc.setFontSize(6);doc.setFont('helvetica','normal');doc.setTextColor(C.cinzaMed[0],C.cinzaMed[1],C.cinzaMed[2]);doc.text('Estimativa. Auto de infração oficial deve ser lavrado por servidor habilitado da SPU (Arts. 27 e 29 – IN/SPU nº 23/2020).',ML,FOOTER_Y+10);}
  doc.save('memoria_calculo_spu_'+dg.replace(/\//g,'-')+'.pdf');
}

function gerarPDFCorrecao(){
  var d=dadosCorrecao;
  if(!d.results||d.results.length===0){alert('Calcule a correção antes de gerar o PDF.');return;}

  var doc=new window.jspdf.jsPDF({orientation:'landscape',unit:'mm',format:'a4'});
  var PW=297,PH=210,ML=14,MR=14,CW=PW-ML-MR,FOOTER_Y=196,MAX_Y=190,y=0;
  var C={cinzaEsc:[44,44,42],cinzaMed:[136,135,128],verde:[15,110,86],verdeClaro:[225,245,238],azul:[12,68,124],azulClaro:[230,241,251],amar:[133,79,11],amarClaro:[250,238,218],fundo:[244,243,239],branco:[255,255,255]};

  function rect(x,ry,w,h,cor){doc.setFillColor(cor[0],cor[1],cor[2]);doc.rect(x,ry,w,h,'F');}
  function T(s,x,ty,sz,bold,cor){cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty);}
  function TR(s,x,ty,sz,bold,cor){cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty,{align:'right'});}

  var hoje=new Date();
  var dg=(hoje.getDate()<10?'0':'')+hoje.getDate()+'/'+(hoje.getMonth()<9?'0':'')+(hoje.getMonth()+1)+'/'+hoje.getFullYear();
  var p=d.dataRef.split('-');
  var refLabel=p[1]+'/'+p[0];

  var hH=34;
  rect(0,0,PW,hH,C.azulClaro);rect(0,0,5,hH,C.azul);
  T('Ministério da Gestão e da Inovação em Serviços Públicos  |  Indenização por Ocupação Irregular – Art. 10, Lei nº 9.636/1998',ML+2,7,7,false,C.azul);
  T('SECRETARIA DO PATRIMÔNIO DA UNIÃO – SPU/MGI',ML+2,13,8,true,C.azul);
  T('Coordenação-Geral de Fiscalização',ML+2,19,7,true,C.azul);
  TR('Gerado em: '+dg,PW-MR,7,7,false,C.azul);
  T('Indenização por ocupação irregular de imóvel da União - Memória de Cálculo',ML+2,28,10,true,C.cinzaEsc);
  y=40;

  var numProcesso = document.getElementById('num_processo').value || '—';
  var numAuto = document.getElementById('num_auto').value || '—';
  var dataFisc = document.getElementById('data_fisc').value ? fmtDate(document.getElementById('data_fisc').value) : '—';
  var dataNotific = document.getElementById('data_notific').value ? fmtDate(document.getElementById('data_notific').value) : '—';
  var endereco = document.getElementById('endereco').value || '—';
  var autuado = document.getElementById('autuado').value || '—';
  var inicioOcup = document.getElementById('cm_inicio').value ? fmtDate(document.getElementById('cm_inicio').value) : '—';
  var fimOcup = document.getElementById('cm_fim').value ? fmtDate(document.getElementById('cm_fim').value) : (document.getElementById('cm_data_calc').value ? fmtDate(document.getElementById('cm_data_calc').value) : '—');
  var areaTotal = d.area ? fmtN(d.area,2)+' m²' : '—';

  function dadoL(label,val,yy){T(label+':',ML+2,yy,7.5,true,C.cinzaEsc);T(val,ML+40,yy,7.5,false,C.cinzaEsc);}
  function dadoR(label,val,yy){T(label+':',ML+CW/2+2,yy,7.5,true,C.cinzaEsc);T(val,ML+CW/2+40,yy,7.5,false,C.cinzaEsc);}
  rect(ML,y,CW,28,C.fundo);
  T('Dados da fiscalização',ML+3,y+5,8,true,C.azul);
  dadoL('Processo',numProcesso,y+10); dadoR('Data da fiscalização',dataFisc,y+10);
  dadoL('Auto de infração',numAuto,y+15); dadoR('Data da notificação',dataNotific,y+15);
  dadoL('Ocupação irregular - início/fim',inicioOcup+' a '+fimOcup,y+20); dadoR('Área',areaTotal,y+20);
  dadoL('Responsável / autuado',autuado,y+25); dadoR('Localização',endereco,y+25);
  y+=30;

  rect(ML,y,CW,8,C.fundo);
  T('Índice: '+d.indiceLabel,ML+3,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+145,y+5.5,8,false,C.cinzaMed);
  T('Data de referência: '+refLabel,ML+150,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+195,y+5.5,8,false,C.cinzaMed);
  T('Fonte: BCB',ML+200,y+5.5,8,false,C.cinzaEsc);
  y+=11;

  var cPer=24,cDat=48,cAno=22,cVal=28,cFat=24,cAtual=32,cTer=35,cVdp=56;
  var tHead=[['Período','Data base','Ano\nBase','Valor Base (R$)\nPVG/m² ou VDP','Fator de\ncorreção','Valor Atualizado\nR$ (m² ou VDP/área)','Valor do imóvel\nR$','10% do VDP/Ano\nR$']];
  var tBody=[];

  d.results.forEach(function(r){
    if(r.errored){
      tBody.push([r.num,fmtDate(r.ini)+'\n'+fmtDate(r.fim),r.anoBase,'ERRO','—','—','—',r.errorMsg.substring(0,30)]);
    }else{
      var anoLabel=r.anoBase+(r.full?'':'*');
      var areaUsar=(r.area>0?r.area:d.area)||0;
      var fator=(r.fator||1);
      var fatorExibido = r.fator ? fmtN(r.fator,6) : 'Não aplicado';
      var valBaseTxt, valAtualizadoTxt, valorTerreno, vdp;

      if(r.vdp>0){
        var base=r.vdp*fator;
        valorTerreno=base;
        vdp=valorTerreno*0.10;
        valBaseTxt=fmt(r.vdp);
        valAtualizadoTxt=areaUsar>0?fmtN(base/areaUsar,2):'—';
      } else {
        var baseP=r.pvg*fator;
        valorTerreno=baseP*areaUsar;
        vdp=valorTerreno*0.10;
        valBaseTxt=fmtN(r.pvg,2);
        valAtualizadoTxt=fmtN(baseP,2);
      }
      tBody.push([r.num,fmtDate(r.ini)+'\n'+fmtDate(r.fim),anoLabel,valBaseTxt,fatorExibido,valAtualizadoTxt,fmt(valorTerreno),fmt(vdp)]);
      if(r.itens && r.itens.length){
        tBody.push([{content:'Detalhamento Correção IPCA – Período '+r.num+' (Jan/'+r.anoBase+' a '+String(d.refMes).padStart(2,'0')+'/'+d.refAno+')', colSpan:8, styles:{fontStyle:'bold', fillColor:C.azulClaro, textColor:C.azul, fontSize:7, halign:'left', cellPadding:2}}]);
        tBody.push([
          {content:'Mês/Ano', colSpan:2, styles:{fontStyle:'bold', halign:'center', fillColor:[240,240,240], fontSize:7}},
          {content:'IPCA (%)', colSpan:2, styles:{fontStyle:'bold', halign:'center', fillColor:[240,240,240], fontSize:7}},
          {content:'Fator mensal', colSpan:2, styles:{fontStyle:'bold', halign:'center', fillColor:[240,240,240], fontSize:7}},
          {content:'Fator acumulado', colSpan:2, styles:{fontStyle:'bold', halign:'center', fillColor:[240,240,240], fontSize:7}}
        ]);
        var ac=1;
        r.itens.forEach(function(it){
          var pData=it.data.split('/');
          var taxa=parseFloat(String(it.valor).replace(',','.'));
          ac *= (1+taxa/100);
          tBody.push([
            {content:pData[1]+'/'+pData[2], colSpan:2, styles:{halign:'center', fontSize:7}},
            {content:fmtN(taxa,2)+'%', colSpan:2, styles:{halign:'right', fontSize:7}},
            {content:fmtN((1+taxa/100),6), colSpan:2, styles:{halign:'right', fontSize:7}},
            {content:fmtN(ac,6), colSpan:2, styles:{halign:'right', fontSize:7}}
          ]);
        });
      }
    }
  });

  doc.autoTable({
    startY:y, head:tHead, body:tBody,
    margin:{left:ML,right:MR}, tableWidth:CW,
    headStyles:{fillColor:C.azulClaro,textColor:C.azul,fontStyle:'bold',fontSize:7.5,cellPadding:3,halign:'center',valign:'middle'},
    didParseCell:function(data){ if(data.section==='head' && data.column.index===7){ data.cell.styles.halign='right'; } },
    bodyStyles:{fontSize:8,textColor:C.cinzaEsc,cellPadding:3,valign:'middle'},
    columnStyles:{
      0:{cellWidth:cPer,halign:'center',fontStyle:'bold'},
      1:{cellWidth:cDat,halign:'center',fontSize:7.5},
      2:{cellWidth:cAno,halign:'center'},
      3:{cellWidth:cVal,halign:'right'},
      4:{cellWidth:cFat,halign:'right',fontSize:7},
      5:{cellWidth:cAtual,halign:'right'},
      6:{cellWidth:cTer,halign:'right'},
      7:{cellWidth:cVdp,halign:'right',fontStyle:'bold'}
    },
    alternateRowStyles:{fillColor:[249,248,245]},
    showFoot:'lastPage',
    foot:[['','','','','','','Total',fmtN(d.totalVdp,2)]],
    footStyles:{fillColor:C.verdeClaro,textColor:C.verde,fontStyle:'bold',fontSize:8.5,cellPadding:3,halign:'right'}
  });
  y=doc.lastAutoTable.finalY+5;

  if(y+16<MAX_Y){
    rect(ML,y,CW,14,C.verdeClaro);
    T('TOTAL DA INDENIZAÇÃO (10% do VDP):',ML+4,y+9,10,true,C.verde);
    TR('R$ '+fmtN(d.totalVdp,2),PW-MR-2,y+9,13,true,C.verde);
    y+=18;
  }

  var fracNotas=d.results.filter(function(r){return !r.errored&&!r.full;});
  if(fracNotas.length>0&&y+7*fracNotas.length<MAX_Y){
    fracNotas.forEach(function(r){
      var txt='* Período '+r.num+': '+r.days+' dias (fração de ano). Nos termos do art. 10, par. único, Lei 9.636/1998 e art. 19, §2º, da IN SPU/MGI nº 304/2026, a indenização é cobrada integralmente – "ano ou fração de ano" equivale ao período anual inteiro.';
      var ls=doc.splitTextToSize(txt,CW-4);
      T(ls.join('\n'),ML,y,6.5,false,C.cinzaMed);
      y+=ls.length*3.8+2;
    });
    y+=2;
  }

  if(y+12<MAX_Y){
    rect(ML,y,CW,10,C.fundo);
    T('Base legal:',ML+3,y+4,7,true,C.cinzaEsc);
    T('Art. 10, par. único, Lei nº 9.636/1998 – Indenização: 10% do domínio pleno por ANO OU FRAÇÃO DE ANO (período inteiro).  |  Art. 19, §2º, IN SPU/MGI nº 304/2026.',ML+22,y+4,6.5,false,C.cinzaMed);
    T('Correção aplicada sobre o valor da PVG de cada Ano Base, acumulada até '+refLabel+'. Fração de ano é cobrada como período inteiro.',ML+3,y+8.5,6.5,false,C.cinzaMed);
    y+=14;
  }

  var nPags=doc.internal.getNumberOfPages();
  for(var pg=1;pg<=nPags;pg++){
    doc.setPage(pg);
    rect(0,FOOTER_Y,PW,14,C.azulClaro);
    rect(0,FOOTER_Y,5,14,C.azul);
    T('SPU/MGI  –  SECRETARIA DO PATRIMÔNIO DA UNIÃO',ML,FOOTER_Y+4,7,true,C.azul);
    T('Coordenação-Geral de Fiscalização',ML,FOOTER_Y+8.5,7,true,C.azul);
    T('Gerado em: '+dg+'  |  Pág. '+pg+'/'+nPags,ML,FOOTER_Y+12,6,false,C.cinzaMed);
    T('Documento de uso interno. Estimativa de cálculo baseada em dados do Banco Central do Brasil.',ML+120,FOOTER_Y+12,6,false,C.cinzaMed);
  }

  doc.save('correcao_monetaria_pvg_'+dg.replace(/\//g,'-')+'.pdf');
}

function gerarPDFProjecao(){
  var d = dadosProjecao;
  if(!d.results || d.results.length === 0){ alert('Calcule a projeção antes de gerar o PDF.'); return; }

  var doc = new window.jspdf.jsPDF({orientation:'landscape',unit:'mm',format:'a4'});
  var PW=297,PH=210,ML=14,MR=14,CW=PW-ML-MR,FOOTER_Y=196,MAX_Y=190,y=0;
  var C={cinzaEsc:[44,44,42],cinzaMed:[136,135,128],verde:[15,110,86],verdeClaro:[225,245,238],azul:[12,68,124],azulClaro:[230,241,251],fundo:[244,243,239]};

  function rect(x,ry,w,h,cor){doc.setFillColor(cor[0],cor[1],cor[2]);doc.rect(x,ry,w,h,'F');}
  function T(s,x,ty,sz,bold,cor){cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty);}
  function TR(s,x,ty,sz,bold,cor){cor=cor||C.cinzaEsc;doc.setFontSize(sz||9);doc.setFont('helvetica',bold?'bold':'normal');doc.setTextColor(cor[0],cor[1],cor[2]);doc.text(String(s),x,ty,{align:'right'});}

  var hoje = new Date();
  var dg = (hoje.getDate()<10?'0':'')+hoje.getDate()+'/'+(hoje.getMonth()<9?'0':'')+(hoje.getMonth()+1)+'/'+hoje.getFullYear();

  rect(0,0,PW,26,C.azulClaro);rect(0,0,5,26,C.azul);
  T('SECRETARIA DO PATRIMÔNIO DA UNIÃO – SPU/MGI',ML+2,7,8,true,C.azul);
  T('Ministério da Gestão e da Inovação em Serviços Públicos  |  Memória de Cálculo de Projeção da PVG',ML+2,13,7,false,C.azul);
  T('Tabela – ' + d.acao + ' via BCB',ML+2,20,10,true,C.cinzaEsc);
  TR('Gerado em: '+dg,PW-MR,7,7,false,C.cinzaMed);
  y=30;

  rect(ML,y,CW,8,C.fundo);
  T('Valor Base: '+d.valBase+' ('+d.dataBase+')',ML+3,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+55,y+5.5,8,false,C.cinzaMed);
  T('Área: '+fmtN(d.area)+' m²',ML+60,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+100,y+5.5,8,false,C.cinzaMed);
  T('Ação: '+d.acao,ML+105,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+155,y+5.5,8,false,C.cinzaMed);
  T('Índice: '+d.indiceLabel,ML+160,y+5.5,8,false,C.cinzaEsc);
  T('|',ML+200,y+5.5,8,false,C.cinzaMed);
  T('Fonte: BCB',ML+205,y+5.5,8,false,C.cinzaEsc);
  y+=11;

  var tHead=[['Período Alvo','Valor Base (R$)','Período do Índice (BCB)','Fator Acumulado','Operação','Valor Projetado\n(R$/m²)','Valor do Imóvel\n(R$)','10% do VDP/Ano\n(R$)']];
  
  var tBody=[];
  d.results.forEach(function(r){
    var fatorExibido = r.fator ? fmtN(r.fator,6) : 'Não aplicado';
    var valProjetado = r.proj;
    var valorTerreno = valProjetado * d.area;
    var vdp = valorTerreno * 0.10;
    tBody.push([r.alvo, fmt(r.base), r.dtStr, fatorExibido, (r.op||'—'), fmtN(valProjetado,2), fmt(valorTerreno), fmt(vdp)]);
  });

  doc.autoTable({
    startY:y, head:tHead, body:tBody,
    margin:{left:ML,right:MR}, tableWidth:CW,
    headStyles:{fillColor:C.azulClaro,textColor:C.azul,fontStyle:'bold',fontSize:8,cellPadding:3,halign:'center',valign:'middle'},
    bodyStyles:{fontSize:8.5,textColor:C.cinzaEsc,cellPadding:3,valign:'middle'},
    columnStyles:{
      0:{halign:'center',fontStyle:'bold'},
      1:{halign:'right'},
      2:{halign:'center',fontSize:7.5},
      3:{halign:'right'},
      4:{halign:'center'},
      5:{halign:'right',fontStyle:'bold'},
      6:{halign:'right'},
      7:{halign:'right',fontStyle:'bold',textColor:C.verde}
    },
    alternateRowStyles:{fillColor:[249,248,245]},
    showFoot:'lastPage',
    foot:[['','','','','','','Total Apurado (VDP)',d.totalVdpStr]],
    footStyles:{fillColor:C.verdeClaro,textColor:C.verde,fontStyle:'bold',fontSize:8.5,cellPadding:3,halign:'right'}
  });
  y = doc.lastAutoTable.finalY + 5;

  if(y+16 < MAX_Y){
    rect(ML,y,CW,14,C.verdeClaro);
    T('TOTAL DA INDENIZAÇÃO (10% do VDP):',ML+4,y+9,10,true,C.verde);
    TR(d.totalVdpStr,PW-MR-2,y+9,13,true,C.verde);
    y+=18;
  }

  if(y+14 < MAX_Y){
    rect(ML,y,CW,12,C.fundo);
    T('Nota metodológica:',ML+3,y+4,7,true,C.cinzaEsc);
    T('A descapitalização pressupõe a divisão do valor base pelo índice acumulado. A capitalização utiliza a multiplicação. A projeção respeita',ML+3,y+8,6.5,false,C.cinzaMed);
    T('o limite do prazo exigível de 5 anos (Art. 1º, Decreto nº 20.910/1932 e Art. 47, Lei nº 9.636/1998) para resguardo jurídico da União.',ML+3,y+11,6.5,false,C.cinzaMed);
  }

  var nPags = doc.internal.getNumberOfPages();
  for(var pg=1; pg<=nPags; pg++){
    doc.setPage(pg);
    rect(0,FOOTER_Y,PW,14,C.azulClaro);
    doc.setFontSize(7);doc.setFont('helvetica','bold');doc.setTextColor(C.azul[0],C.azul[1],C.azul[2]);
    doc.text('SPU/MGI – Projeção de Valores  |  Ação: '+d.acao+'  |  Gerado em: '+dg+'  |  Pág. '+pg+'/'+nPags,ML,FOOTER_Y+5);
    doc.setFontSize(6);doc.setFont('helvetica','normal');doc.setTextColor(C.cinzaMed[0],C.cinzaMed[1],C.cinzaMed[2]);
    doc.text('Estimativa de cálculo baseada em dados abertos do Banco Central do Brasil. Valores devem ser validados pela equipe técnica.',ML,FOOTER_Y+9.5);
  }

  doc.save('projecao_pvg_'+dg.replace(/\//g,'-')+'.pdf');
}
</script>

  <div class="back-link-wrapper back-link-bottom">
    <a href="index.html" class="back-link">
      <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="vertical-align:middle;margin-right:6px"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg>
      Voltar para Seleção
    </a>
  </div>

</div>
</main>
</body>
</html>