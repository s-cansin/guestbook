<% @Language=VBScript %>
<!-- #include file="parola.asp" -->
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
<p align="center"><font color="#3366FF"><b>YEPÝSYENÝ ONLÝNE ZÝYARETÇÝ DEFTERÝ YÖNETÝM PANELÝ</b></font>
</p>
<html>
<body text="#000000" link="#000000" vlink="#000000" alink="#000000">
<div align="center">
  <center>
    <table border="0" cellpadding="0" cellspacing="0" width="600">
      </table>
  </center>
</div>
<div align="center"> <font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif"><center> 
  </font> 
  <table border="0" cellpadding="0" cellspacing="0" width="600">
    <tr> 
      <td> <form method="POST" action="guestbook.asp?islem=ekle">
          <div align="center"> </div>
          <div align="center"> 
            <table border="0" cellpadding="0" width="299" height="116">
              <tr bgcolor="#FFFFFF"> 
                <td width="295" height="17"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp; 
                  <input name="ad" type="text" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000" value="Administrator" size="41">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td width="295" height="17"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp; 
                  <input name="email" type="text" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000" value="info@yepisyeni.com" size="41">
                  </font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td width="295" height="1"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp; 
                  <input name="website" type="text" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000" value="http://www.yepisyeni.com" size="41"></font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td width="295" height="61"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif">&nbsp; 
                  <textarea rows="5" name="mesaj" cols="39" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000">Mesajýnýzý yazýnýz...</textarea>
                  <br>
                  &nbsp; 
                  <input name="tarih" type="hidden" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000" value="<%=(Date)%>" size="40"><%
dim temp, ip
temp = Request.ServerVariables("HTTP_X_FORWARDED_FOR")
If temp<>"" Then 
ip = temp
else
ip = Request.ServerVariables("REMOTE_ADDR")
end if
%><input type="hidden" name="ip" size="6" title="Adýnýzý veya nickinizi yazýn" value="<%=ip%>"></font></td>
              </tr>
              <tr bgcolor="#FFFFFF"> 
                <td width="295" height="19"> <p align="center"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
                    <input type="submit" value="Mesajý Ekle" name="submit" class="form" style="font-family: Verdana; font-size: 8pt; color: #000000; border: 1 solid #000000">
                    </font></td>
              </tr>
            </table>
          </div>
        </form></td>
    </tr>
  </table>
</div>
<font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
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
  <center>
    <font face="Verdana, Arial, Helvetica, sans-serif"><br>
    <font color="#333399" size="1"><strong>Veritabaný`nda Kayitli Olan </strong></font></font> 
    <strong>
    <font face="Verdana, Arial, Helvetica, sans-serif" size="1" color="#333399">
    Mesajlar</font></strong><table border="0" cellpadding="0" width="304" bgcolor="#FFFFFF">
      <tr> 
        <td width="300" bgcolor="#FFFFFF" valign="top"> <div align="center"> <font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
            <%
Set yeniasp = Server.CreateObject("ADODB.Recordset")
sor = "Select * from guestbook order by id desc"
yeniasp.Open sor,Sur,1,3

if yeniasp.eof or yeniasp.bof then
Response.Write "<p align=left><b><font color=#1D5A87>»</font></b> Hiç mesaj yok...</p>"
end if
%>
            </font> 
            <table border="0" cellpadding="0" cellspacing="0" width="300">
              <%
for i = 1 to 999999999
if yeniasp.eof then exit for
%>
              <tr> 
                <td width="250" height="15"><font color="#333399" size="1" face="Verdana, Arial, Helvetica, sans-serif" title="IP Numarasý:<%=yeniasp("ip")%>-Eklenme Tarihi:<%=yeniasp("tarih")%>"> 
                  <%=yeniasp("mesaj")%></font></td>
                <td width="50" height="15"><a href="guestbook.asp?islem=sil&id=<%=yeniasp("id")%>">
                <img src="../images/delete_icon.gif" border="0"></a></td>
              </tr>
              <%
yeniasp.movenext
Next
yeniasp.close
set yeniasp = Nothing
%>
            </table>
          </div></td>
      </tr>
    </table>
  <%sub ekle
Set Sur = Server.CreateObject("ADODB.Connection")
Sur.Open "DRIVER={Microsoft Access Driver (*.mdb)}; DBQ=" & Server.MapPath("../database/guestbook.mdb")

Set gir = server. CreateObject("ADODB.Recordset")
kayit = "Select * from guestbook"
gir.Open kayit,sur,1,3

Dim ad, email, website, tarih, ip, mesaj

mesaj = request.form("mesaj")
ip = request.form("ip")
tarih = request.form("tarih")
website = request.form("website")
email = request.form("email")
ad = request.form("ad")

if mesaj="" then
Response.Write "<center>Lütfen tüm alanlarý doldurunuz...</center>"
Response.End

else
gir.AddNew
gir("ad") = ad
gir("email") = email
gir("website") = website
gir("tarih") = tarih
gir("ip") = ip
gir("mesaj") = mesaj
gir.Update

Response.Redirect Request.ServerVariables("HTTP_REFERER")

end if
end sub
%>
</font> 
</div>
</body>
</html>
<p align="center">&nbsp;</p>
<p align="center"><u><font color="#0000FF">
<a target="_blank" href="http://www.yepisyeni.com"><font color="#0000FF">http://www.yepisyeni.com</font></a></font></u></p>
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