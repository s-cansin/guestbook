<% @Language=VBScript %>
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
Set Sur = Server.CreateObject("ADODB.Connection")
Sur.Open "DRIVER={Microsoft Access Driver (*.mdb)}; DBQ=" & Server.MapPath("../database/guestbook.mdb")
%>

<html>
<%
'Baglantý dosyamýzý include ettiðimize göre artýk veritabanýndan bilgilerimizi alabiliriz
Set yeniasp = Server.CreateObject("ADODB.Recordset")
sor = "Select * from guestbook order by id desc"
yeniasp.Open sor,Sur,1,3

'Yapacaðýmýz sayfalama için tanýmlama
shf = Request.QueryString("shf")
if shf="" then 
shf=1
end if

%>
<body text="#3333FF" link="#333399" vlink="#333399" alink="#333399" bgcolor="#D7F2FF">
<div align="center"> 
  <center>
    <table border="0" cellpadding="0" cellspacing="0" width="468">
      <tr> 
        <td height="15">
        <p align="center"><u><b><font color="#0000FF">YEPÝSYENÝ.COM ZÝYARETÇÝ DEFTERÝ</font></b></u></td>
      </tr>
    </table>
  </center>
</div>
<div align="center"> 
  <center>
    <font color="#1D4196" size="1" face="Verdana, Arial, Helvetica, sans-serif"> 
    <%'Veritabanýnda kayit yoksa eðer bunu belirtmemiz gerekir deðil mi?
If yeniasp.eof then
Response.Write "<center>Veritabanýnda kayýtlý mesaj yok...</center>"
Response.End
End If
%>
    </font> 
    <table border="0" cellpadding="1" cellspacing="0" width="468">
      <% yeniasp.pagesize = 10 
yeniasp.absolutepage = shf
sayfa = yeniasp.pagecount
for i=1 to yeniasp.pagesize
if yeniasp.eof then exit for
%><font color="#0000FF"> </font>
      <tr> 
        <td width="517" bgcolor="#6699FF">
        <table width="100%" border="1" cellpadding="2" cellspacing="0" bgcolor="#6699FF" bordercolor="#3333FF" style="border-collapse: collapse">
            <tr> 
              <td bgcolor="#6699FF">
              <div align="center" style="width: 462; height: 23"> 
              <p align="left" style="margin-top: -5"><br>
                    </font>
                  <font color="#000000" size="2" face="Verdana, Arial, Helvetica, sans-serif">
                    Yazan:</font><font size="2" face="Verdana, Arial, Helvetica, sans-serif">
                  <font color="#1D4196" face="Verdana, Arial, Helvetica, sans-serif">
                  <a href="mailto:<%=yeniasp("email")%>">
                  <font color="#3333FF">
                  <img border="0" src="../images/emotions/ao.gif"><%=yeniasp("ad")%></font></a></font></font> </p>
                  <p align="left" style="margin-top: -5"><font color="#000000">
                  Website: </font><img border="0" src="../images/emotions/link.gif"><a href="<%=yeniasp("website")%>" target="_blank"><%=yeniasp("website")%></a></p>
                  <p align="left" style="margin-top: -5">
                    </font><font color="#000000">Mesaj: </font><font title="Eklenme Tarihi:<%=yeniasp("tarih")%>"><%=yeniasp("mesaj")%></font></font><font size="2" color="#0000FF">
                  </font>
                  </div></td>
            </tr>
          </table></td>
      </tr>
      <tr> 
        <td><font color="#0000FF">&nbsp; </td>
      </tr>
      <%yeniasp.movenext%>
      <% next %> </font>
    </table>
  </center>
</div>
<div align="center"> 
  <center>
    <table border="1" cellpadding="0" cellspacing="0" width="468" bgcolor="#6699FF" bordercolor="#3333FF" style="border-collapse: collapse">
      <tr> 
        <td> <p align="left"> 
        <font color="#0000FF" size="1" face="Verdana, Arial, Helvetica, sans-serif">Sayfa 
            : 
            <%
for y=1 to sayfa 
if shf=y then
response.write y
else
response.write "<b> <a href=""read.asp?shf="&y&""">"&y&"</a></b>"
end if
next
%>
            <style>
<!--
a{text-decoration:none}
//-->
        </style>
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
            </font> </td>
      </tr>
    </table>
  </center>
</div>
<p align="center"><a target="_blank" href="http://www.yepisyeni.com"><u>
<font color="#0000FF">http://www.yepisyeni.com</font></u></a></p>
</p>
</body>
</html>