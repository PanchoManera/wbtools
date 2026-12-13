/* WBColumns installer for AmigaOS 3.2. RX RAM:wb.rexx */
trace off
parse upper arg mode .
if ~show('L','rexxsupport.library') then call addlib 'rexxsupport.library',0,-30,0
target = 'C:WBColumns'
boot = 'SYS:WBStartup/WBColumns-Start'
info = boot || '.info'
stage = 'RAM:WBColumns-Check'
bin = ''
bin = bin || '000003f30000000000000001000000000000000000001eea000003e90000019b48e73f3e2f002f08'x
bin = bin || '61000292508f4cdf7cfc4e752f09610000d4588f4e7548e700222c6f000c226f001091c895ca4eae'x
bin = bin || 'ff824cdf44004e75202f0008226f0004323cfdd86010226f0004323cfe62600693c9323cfeda2f0e'x
bin = bin || '2c7800044eb610002c5f4e752f0e2c780004206f00084eaefe80206f00084eaefe8c2c5f4e752f0e'x
bin = bin || '2c7800044eaeff7c226f00084eaefe862c5f4e752f0e2c6f000872644eaeff3a2c7800047000223c'x
bin = bin || '000010004eaefece0280000010002c5f4e7500002f0a226f000891c810318800246f000c12328800'x
bin = bin || '4a0067065288b20067ea0280000000ff0281000000ff9081245f4e75598f48e73f38246f002c206a'x
bin = bin || '0018b0fc0000670000fe286a0008b8fc0000670000f2362a00206f0000ea382a00226f0000e21e28'x
bin = bin || '0036488748c75c8710280037488048c05c803268000812280038488192c12c095d863668000a1228'x
bin = bin || '0039488196c15d8b2268002eb2fc0000671a1229001e48813241528992e8000622095a81b0816e04'x
bin = bin || '20095c80223a3e2a41fa3e2a24102a018a8243fa3e104a856668228743fa3e02228043fa3df82286'x
bin = bin || '43fa3dee228b43fa3decbc91665843fa3de0b7d166504a81675e47fa3df47e002c0bbe826c404a6b'x
bin = bin || '007666263a2a000cba6b006c661cb66b006e6616b86b007066102f0c2f0b41fafedc4e90508f4a80'x
bin = bin || '675e528747eb007860c8be91660843fa3d98b09167a041fa3d9c7001208070034cdf1cfc588f4e75'x
bin = bin || '0c820000008067e62002528020802002e98826009682e78b41fa3d7e47f03800226a000816311800'x
bin = bin || '1783180067365281766cb68166ea60b62007e988204091c72008e7882040d1c6317c0001007643fa'x
bin = bin || '3d38529135680072001c35680074001e700260949082e78831aa000c086c31aa0020086e31aa0022'x
bin = bin || '087031aa001c087231aa001e08744270087660d44fefffd848e73f3a246f005841fafda64e902040'x
bin = bin || '4aa800ac66144868005c41fafda84e902800588f7c014a80661e226f0054b4fc000067100c110020'x
bin = bin || '6f000128b4fc00006600012e78007c004878002d487a035f45fafd464e922a0048780025487a0361'x
bin = bin || '4e922f4000484fef00104a856700032c4a806700032041fafda42f48004843fa034c2f49004c41fa'x
bin = bin || '054443fafce82149000847fa3c68429343fa3c66429143fa3c58429145fa3c5e42922f082f0541fa'x
bin = bin || 'fcce4e90508f4a80670002ce4a93660002c826124a86667441fa051a4a90676c41fa050eb6906664'x
bin = bin || '47fa050e99cc4dfafd3cb68c6f4445fa3c207e002f4a00344a6a0076660000c4302b006cb06a006c'x
bin = bin || '660000b82f0b2f0a4e96508f2400660000aa2007e9889087e788206f003431bc00010876b6876600'x
bin = bin || '00a241fa3c527000b6806e0000b84a8367000184267a3bb62f7a3bae003c45fa3bc049fa0280220c'x
bin = bin || '204a7e00b6876f0000ec2c412407600000a05289538a6000fec6538a6000fece0c310020a8ff6ff2'x
bin = bin || '7004b08a661e91c847fa02261231880048810281000000df1033880048803440b5c1670e740a2002'x
bin = bin || '4cdf5cfc4fef00284e7552887004b08866d278007c016000fe90528745ea0078b6876600ff2c6000'x
bin = bin || 'ff62528c47eb006eb68c6600ff0e2f2f003841fafc184e90588f4a806700fea06000011642505280'x
bin = bin || '41e800786000ff3a53822caf0034598e4a8267282f6efffc00342f082f2f00382f4100342f480038'x
bin = bin || '226f00504e91508f222f002c206f00304a806eccd482d482226f004c23882800528741e800785881'x
bin = bin || '6000ff122f7a3aa200402f7a3aa0004442af003470007400206f003cb6af00346e624a80673441fa'x
bin = bin || '3a9872012081487a035c2f0541fafb084e90508f4a806700010841fa3a784a90660000fe43fa3a76'x
bin = bin || '207a3a66b1d1660000f04a86660000f0223a3a6241fa03427000b2806e0000bc41fa032e208141fa'x
bin = bin || '032c7001208074006000ff1422543e29007048c72207d288b2af00406f0a47f328067400206f003c'x
bin = bin || '3c69006e220ed28bb2af00446e0a2207d288b2af00406f3674054a866700fed82f2f003841fafaa0'x
bin = bin || '4e90588f4a85670a2f0541fafa924e90588f4a846700fe802f0441fafaba4e90588f6000fe72588c'x
bin = bin || '3229007248c1b28b662c3229007448c1b1c156c1488148c144818081334b00723348007441f07806'x
bin = bin || 'bdc26f02240e52af00346000fef8700160e2316a006c006c2248264a141b12c266fa528045ea0078'x
bin = bin || '41e8006e6000ff24740a6000ff6e74006000ff6e74146000ff7874144aaf00386600ff5e6000ff74'x
bin = bin || '4f4e434500776f726b62656e63682e6c69627261727900646f732e6c6962726172790000000003f2'x
launcher = ''
launcher = launcher || '49662045584953545320433a5742436f6c756d6e730a202052756e203e4e494c3a203c4e494c3a20'x
launcher = launcher || '433a5742436f6c756d6e730a456e6449660a'x
icon = ''
icon = icon || 'e3100001000000000000000000200014000400030001000000010000000000000000000000000000'x
icon = icon || '00000000000000010400000000010000000180000000800000000000000000000000000020000000'x
icon = icon || '00000020001400020000000103000000000000000000000000003f1f8fcc3f1f8fcc3f1f8fcc3f1f'x
icon = icon || '8fcc0000000c0000000c3f1f8fcc3f1f8fcc3f1f8fcc3f1f8fcc0000000c0000000c3f1f8fed3f1f'x
icon = icon || '8fde3f1f8fcc3f1f8fc00000000000000000000000007f3f9fc07e3f1f807e3f1f807e3f1f804020'x
icon = icon || '1000000000007f3f9fc07e3f1f807e3f1f807e3f1f8040201000000000007f3f9fc07e3f1f807e3f'x
icon = icon || '1f807e3f1f8040201000000000000000000000000008433a49636f6e58000000000c0000000c5749'x
icon = icon || '4e444f573d4e494c3a000000000844454c41593d3000'x
if length(bin) ~= 1680 then call fail 'Datos incompletos.'
if ~exists('SYS:WBStartup') then call fail 'Falta SYS:WBStartup.'
if ~exists('C:IconX') then call fail 'Falta C:IconX.'
call checkfile target,bin
call checkfile boot,launcher
call checkfile info,icon
call checkfile stage,bin
if active() then do
  say 'WBColumns ya esta activo. No se inicia otra copia.'
end
else do
  say 'Probando WBColumns en RAM...'
  temporary = ~exists(stage)
  call putfile stage,bin
  call runok 'Protect ' || stage || ' +e'
  address command stage 'ONCE'
  resultcode = rc
  if temporary then call runok 'Delete >NIL: ' || stage || ' QUIET'
  if resultcode = 5 then call fail 'No hay espacio para todos los iconos.'
  if resultcode ~= 0 then call fail 'Fallo la prueba en RAM. RC=' || resultcode
end
call putfile target,bin
call runok 'Protect C:WBColumns +e'
call putfile boot,launcher
call runok 'Protect SYS:WBStartup/WBColumns-Start +s'
call putfile info,icon
say 'Instalado en C:WBColumns. Inicio automatico en SYS:WBStartup.'
if ~active() then do
  call runok 'Run >NIL: <NIL: C:WBColumns'
  call runok 'Wait 1'
  if ~active() then call fail 'No pude confirmar el proceso. Revisa Status.'
end
say 'WBColumns activo.'
exit 0

active: procedure
  address command 'Status >NIL: COM=C:WBColumns'
  if rc = 0 then return 1
  address command 'Status >NIL: COM=WBColumns'
  return rc = 0

checkfile: procedure
  parse arg path,bytes
  if ~exists(path) then return
  if ~open('wbcheck',path,'R') then call fail 'No se pudo leer ' || path
  got = readch('wbcheck',length(bytes)+1)
  call close 'wbcheck'
  if ~(got == bytes) then call fail 'Archivo diferente, se conserva: ' || path
  return

putfile: procedure
  parse arg path,bytes
  if ~exists(path) then do
    if ~open('wbout',path,'W') then call fail 'No se pudo crear ' || path
    call writech 'wbout',bytes
    call close 'wbout'
  end
  if ~exists(path) then call fail 'No se pudo verificar ' || path
  call checkfile path,bytes
  return

runok: procedure
  parse arg cmd
  address command cmd
  if rc ~= 0 then call fail 'Error al ejecutar ' || cmd
  return

fail: procedure
  parse arg msg
  say msg
  exit 10
