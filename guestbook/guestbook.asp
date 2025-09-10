<%
'   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
'   Yepisyeni Online Guestbook/Ziyaretçi Defteri
'   Bu Script Yepisyeni.com administrator`ý Samed Cansýn tarafýndan dizayn edilmiþ ve kodlanmýþtýr.
'   Bu script`i Copyright`ý silmemeniz dahilinde istediðiniz gibi deðiþtirip kendi sitenize optimize edebilirsiniz.
'   Daha Fazlasi için WwW.Keyifweb.CoM 'a Uðramayi Unutmayiniz.
'   Not : Bu scripti para ile satmak yasaktir.Aksi takdirde mümkün olduðunca 
'   kiþilerin aleyhinde yasal iþlemlere baþvurulacaktýr yasal iþlemlere
'   Daha fazla script?3D wallpaperlar?Webmaster ve WAB servisleri? WAB Browser?
'   O zaman Www.yepisyeni.com
'   _______________________________________________________
%>
<% @Language=VBScript %>
<style>
body         {  
    scrollbar-arrow-color:6699ff;
    scrollbar-base-color:#99BDDF;
    scrollbar-face-color:#F0F8FF
}</style>
<div align="center">
  <center>
  <table border="1" cellpadding="0" cellspacing="0" style="border-collapse: collapse" bordercolor="#6699FF" width="69%" bgcolor="#99CCFF">
  <tr>
    <td width="100%"><p align="center"><span style="letter-spacing: 5"><font color="#3366FF"><u><b>
YEPÝSYENÝ.COM ZÝYARETÇÝ DEFTERÝ</td>
  </tr>
</table></center>
</div>
<script language="Javascript" type="text/javascript">
                      <!-- hide
                      function insertsmilie(smilieface) {
                      		if (document.message.mesaj.createTextRange && document.message.mesaj.caretPos) {
                      			var caretPos = document.message.mesaj.caretPos;
                      			caretPos.text = caretPos.text.charAt(caretPos.text.length - 1) == ' ' ? smilieface + ' ' : smilieface;
                      			document.message.mesaj.focus();
                      		} else {
                      			document.message.mesaj.value+=smilieface;
                      			document.message.mesaj.focus();
                      		}
                      }
                      // -->
</script>
</b></u></font></span>
<body topmargin="0" leftmargin="0">
</p>
<form method="POST" name="message" action="guestbook.asp?islem=ekle" onSubmit="return denetle()">
<center>
<table width="543" height="1">
<tr>
<td width="416" bgcolor="#99CCFF" align="right" height="19">
<p align="center"><font face="Courier New" size="2" color="#3366FF">Adýnýz :</font></td>
<td width="546" height="19">
<font face="Arial" size="1">&nbsp;<input type="text" name="ad" size="58" style="font-family: Georgia; font-size: 10pt; border: 1px solid #99CCFF; padding-left: 4; padding-right: 4; padding-top: 1; padding-bottom: 1; background-color: #ECF5FF; color:#3366FF" title="Adýnýzý veya nickinizi yazýn"></font></td>
</tr>
<tr>
<td width="416" bgcolor="#99CCFF" align="right" height="1">
<p align="left">
<font face="Courier New" size="2" color="#3366FF">E-mail'iniz :</font></td>
<td width="546" height="1">
<font face="Arial" size="1">&nbsp;<input type="text" name="email" size="58" style="font-family: Georgia; font-size: 10pt; border: 1px solid #99CCFF; padding-left: 4; padding-right: 4; padding-top: 1; padding-bottom: 1; background-color: #ECF5FF; color:#3366FF" title="Mevcut e-mail adresinizi yazýn"></font></td>
</tr>
<tr>
<td width="416" bgcolor="#99CCFF" align="right" height="26">
<font face="Courier New" size="2" color="#3366FF">Websiteniz :</font></td>
<td width="546" height="26">
<font face="Arial" size="1">
&nbsp;<input type="text" name="website" size="58" style="font-family: Georgia; font-size: 10pt; border: 1px solid #99CCFF; padding-left: 4; padding-right: 4; padding-top: 1; padding-bottom: 1; background-color: #ECF5FF; color:#3366FF" title="Adýnýzý veya nickinizi yazýn"><input type="hidden" name="tarih" size="7" title="Adýnýzý veya nickinizi yazýn" value="<%=(Date)%>"><%
dim temp, ip
temp = Request.ServerVariables("HTTP_X_FORWARDED_FOR")
If temp<>"" Then 
ip = temp
else
ip = Request.ServerVariables("REMOTE_ADDR")
end if
%><input type="hidden" name="ip" size="6" title="Adýnýzý veya nickinizi yazýn" value="<%=ip%>"></font></td>
</tr>
<tr>
<td width="416" bgcolor="#99CCFF" align="right" height="72">
<p align="center">
<font face="Courier New" size="2" color="#3366FF">Mesajýnýz :</font></td>
<td width="546" height="72">
<font face="Arial" size="1">
<textarea name="mesaj" style="border:1px solid #99CCFF; width:405; height:205; padding-left:4; padding-right:4; padding-top:1; padding-bottom:1; color:#3366FF" rows="1" cols="1" title="Mesajýnýzý Yazýn...">
</textarea>
</font></td>
</tr>
<tr>
<td width="416" bgcolor="#99CCFF" align="right" height="13">
<p align="center"><font face="Courier New" color="#3366FF" size="2">&nbsp;Emotions :</font></td>
<td width="546" height="13">

<a href="Javascript:insertsmilie('<img src=../images/emotions/gul.gif>')" tabindex="-1" style="color: darkblue; text-decoration: underline">
<img src="../images/emotions/gul.gif" border="0"/></a><a href="Javascript:insertsmilie('<img src=../images/emotions/gul.gif>')"><span style="color: #00008B; text-decoration: underline">
</span></a><font color="#000000">
<a href="Javascript:insertsmilie('<img src=../images/emotions/bilmem.gif>')">
<img src="../images/emotions/bilmem.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/dil.gif>')">
<img src="../images/emotions/dil.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/gozkirp.gif>')">
<img src="../images/emotions/gozkirp.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/bilgili.gif>')">
<img src="../images/emotions/bilgili.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/ye.gif>')">
<img src="../images/emotions/ye.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/iyi.gif>')">
<img src="../images/emotions/iyi.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/okuz.gif>')">
<img src="../images/emotions/okuz.gif" border="0"/></a> <a href="Javascript:insertsmilie('<img src=../images/emotions/saskin.gif>')">
<img src="../images/emotions/saskin.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/sinirli.gif>')">
<img src="../images/emotions/sinirli.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/uyu.gif>')">
<img src="../images/emotions/uyu.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/uzgun.gif>')">
<img src="../images/emotions/uzgun.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/pleure.gif>')">
<img src="../images/emotions/pleure.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/ico_mail.gif>')">
<img src="../images/emotions/ico_mail.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/folder_new_big.gif>')">
<img src="../images/emotions/folder_new_big.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/aol.gif>')">
<img src="../images/emotions/aol.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/ao.gif>')">
<img src="../images/emotions/ao.gif" border="0"/></a>
<a href="Javascript:insertsmilie('<img src=../images/emotions/email2.gif>')">
<img src="../images/emotions/email2.gif" border="0"/></a></font><script language="JavaScript" type="text/javascript" src="inc_code.js"></script><script language="JavaScript" type="text/javascript" src="selectbox.js"></script></td>
</tr>
<tr>
<td width="732" bgcolor="#99CCFF" align="right" colspan="2" height="1">
<p align="center">
<font color="#3366FF">
<input type="submit" value="Defteri Ýmzala!" style="font-family: Georgia; font-size: 10pt; border: 1px solid #99CCFF; padding-left: 4; padding-right: 4; padding-top: 1; padding-bottom: 1; background-color: #ECF5FF; color:#3366FF"></font><font color="#3366FF" face="Arial" size="1">
<input type="reset" value="Formu Temizle" name="B2" target="addrForm" style="font-family: Georgia; font-size: 10pt; border: 1px solid #99CCFF; padding-left: 4; padding-right: 4; padding-top: 1; padding-bottom: 1; background-color: #ECF5FF; color:#3366FF">
</font>
</td>
</tr>
</table>
</center>
</form>
<p align="left"><b><font face="Arial" size="2" color="#3366FF">&nbsp;</font><a href="read.asp"><font face="Arial" color="#3366FF" size="2">Ziyaretçi 
defterin oku</font></a></b></p>
<%
Set Sur = Server.CreateObject("ADODB.Connection")
Sur.Open "DRIVER={Microsoft Access Driver (*.mdb)}; DBQ=" & Server.MapPath("../database/guestbook.mdb")

islem = Request.QueryString("islem")
if islem = "sil" then
call sil
elseif islem="yil" then
call yil
elseif islem="ekle" then
call ekle
else
end if
%>
<%
sub sil
id = Request("id")
Set yeniasp = Server.CreateObject("ADODB.RecordSet")
SQL_delete = "DELETE from guestbook WHERE id="&id&""
yeniasp.open SQL_delete,Sur,1,3
response.redirect Request.ServerVariables("HTTP_REFERER")
end sub
%>
</font> 
<div align="center"> 
  <center>
    <table border="0" cellpadding="0" cellspacing="0" width="600">
      <tr> 
        <td></td>
      </tr>
    </table>
  </center>
</div>
<div align="center"> 
  <center>
  <p></p>
  </center>
</div>
<div align="center"> 
  &nbsp;</div>
<%sub ekle
Set Sur = Server.CreateObject("ADODB.Connection")
Sur.Open "DRIVER={Microsoft Access Driver (*.mdb)}; DBQ=" & Server.MapPath("../database/guestbook.mdb")

Set gir = server. CreateObject("ADODB.Recordset")
kayit = "Select * from guestbook"
gir.Open kayit,sur,1,3

Dim ad, email, website, mesaj, tarih ,ip

ad = request.form("ad")
email = request.form("email")
website = request.form("website")
mesaj = request.form("mesaj")
tarih = request.form("tarih")
ip = request.form("ip")

if email="" or mesaj="" then
Response.Write "<center>Lütfen tüm alanlarý doldurunuz...</center>"
Response.End

else
gir.AddNew
gir("ad") = ad
gir("email") = email
gir("mesaj") = mesaj
gir("website") = website
gir("tarih") = tarih
gir("ip") = ip
gir.Update
%>
<META HTTP-EQUIV="refresh" CONTENT="0;URL=  read.asp ">
<%
end if
end sub
%>
<%
'   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
'   Yepisyeni Online Guestbook/Ziyaretçi Defteri
'   Bu Script Yepisyeni.com administrator`ý Samed Cansýn tarafýndan dizayn edilmiþ ve kodlanmýþtýr.
'   Bu script`i Copyright`ý silmemeniz dahilinde istediðiniz gibi deðiþtirip kendi sitenize optimize edebilirsiniz.
'   Daha Fazlasi için WwW.Keyifweb.CoM 'a Uðramayi Unutmayiniz.
'   Not : Bu scripti para ile satmak yasaktir.Aksi takdirde mümkün olduðunca 
'   kiþilerin aleyhinde yasal iþlemlere baþvurulacaktýr yasal iþlemlere
'   Daha fazla script?3D wallpaperlar?Webmaster ve WAB servisleri? WAB Browser?
'   O zaman Www.yepisyeni.com
'   _______________________________________________________
%>