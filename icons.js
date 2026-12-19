// Gezeichnete Symbole (statt Emojis): einheitlich auf jedem Gerät, folgen der Textfarbe.
const _ic=d=>`<svg viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${d}</svg>`;
const IC={
  check:_ic('<rect x="3.5" y="3.5" width="17" height="17" rx="4"/><path d="M8 12.4l2.8 2.8L16.2 9"/>'),
  cal:_ic('<rect x="3.5" y="5" width="17" height="15.5" rx="3"/><path d="M3.5 10h17M8 3v4M16 3v4"/><path d="M8 14h3M8 17h6"/>'),
  cam:_ic('<path d="M4 8.5h3l1.6-2.5h6.8L17 8.5h3a1.5 1.5 0 0 1 1.5 1.5v8A1.5 1.5 0 0 1 20 19.5H4A1.5 1.5 0 0 1 2.5 18v-8A1.5 1.5 0 0 1 4 8.5z"/><circle cx="12" cy="13.5" r="3.4"/>'),
  list:_ic('<path d="M10 6.5h10M10 12h10M10 17.5h10"/><path d="M3.6 6.4l1.3 1.3 2.3-2.6M3.6 11.9l1.3 1.3 2.3-2.6"/><circle cx="5.2" cy="17.5" r="1.3"/>'),
  euro:_ic('<circle cx="12" cy="12" r="8.5"/><path d="M15.2 8.6a4 4 0 1 0 0 6.8M7.5 11h5.5M7.5 13.4h5"/>'),
  doc:_ic('<path d="M7 3.5h7l4.5 4.5v11A1.5 1.5 0 0 1 17 20.5H7A1.5 1.5 0 0 1 5.5 19V5A1.5 1.5 0 0 1 7 3.5z"/><path d="M14 3.5V8h4.5M9 12.5h6M9 16h6"/>'),
  note:_ic('<path d="M5 19l.8-3.6L16.4 4.8a1.6 1.6 0 0 1 2.3 0l.5.5a1.6 1.6 0 0 1 0 2.3L8.6 18.2z"/><path d="M14.6 6.6l2.8 2.8"/>'),
  warn:_ic('<path d="M12 4.2l8.6 14.9H3.4z"/><path d="M12 10v4.4M12 17v.2"/>'),
  okc:_ic('<circle cx="12" cy="12" r="8.5"/><path d="M8.2 12.3l2.6 2.6 5-5.6"/>'),
  tick:_ic('<path d="M5 12.5l4.5 4.5L19 7"/>'),
  cloud:_ic('<path d="M7.5 18.5a4.3 4.3 0 0 1-.6-8.6 5.5 5.5 0 0 1 10.6 1.3 3.7 3.7 0 0 1-.5 7.3z"/>'),
  clock:_ic('<circle cx="12" cy="12" r="8.5"/><path d="M12 7.5V12l3 2"/>'),
  bolt:_ic('<path d="M13 2.8L5.5 13.2h5.2L10 21.2l8-11h-5.4z"/>'),
};
// Kachel-Symbol mit Farbfeld; f = blau|orange|lila|gruen|petrol|gelb
const icTile=(n,f)=>`<span class="ti ic-${f}">${IC[n]}</span>`;
// Kleines Symbol in der Textzeile (Buttons, Hinweise)
const icIn=n=>`<span class="ii">${IC[n]}</span>`;
// Fortschrittsring mit Prozentzahl
const icRing=pc=>`<span class="ring${pc>=100?' full':''}" role="img" aria-label="${pc} % erledigt"><svg viewBox="0 0 44 44" width="44" height="44"><circle class="rb" cx="22" cy="22" r="18"/><circle class="rf" cx="22" cy="22" r="18" pathLength="100" stroke-dasharray="${Math.max(0,Math.min(100,pc))} 100" transform="rotate(-90 22 22)"/></svg><b>${pc}<small>%</small></b></span>`;
