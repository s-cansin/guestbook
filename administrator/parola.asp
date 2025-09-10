<%
dim parola
parola = "admin"
if session("administrator") <> parola then
if request.form("administrator") <> parola then
call parolaform
else
session("administrator") = parola
end if
end if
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
<%
sub parolaform
control = "http://" & Request.ServerVariables("HTTP_HOST") & Request.ServerVariables("URL")
%>
  <p align="center"><body bgcolor="#6699FF" text="#333399" link="#333399" vlink="#333399" alink="#333399"><p align="center"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif"><b>Lütfen yönetici þifrenizi giriniz</b>


<form method=post action="<%=control%>">
  <p align="center"> 
    <input type="password" name="administrator" size="20" class="form">
    <br>
    <input type="submit" value="Giriþ Yap" class="form">
  </form>
<p align="center"> 
<p align="center">&nbsp;</p>
  </font>
<%
response.end
end sub
%>