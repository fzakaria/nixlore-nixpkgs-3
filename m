From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add libreoffice dictionaries to hunspell
Date: Sat, 24 Oct 2015 15:36:38 +0000
Message-ID: <10575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10575
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreOffice has many dictionaries. These are hunspell dictionaries. By packaging these as hunspell dictionaries, firefox and thunderbird would also benefit. Only a few languages are currenlty packaged.

git tree of the dictionaries;
http://cgit.freedesktop.org/libreoffice/dictionaries/tree/

link to packaged dictionaries sources:
http://download.documentfoundation.org/libreoffice/src/5.0.2/libreoffice-dictionaries-5.0.2.2.tar.xz

The files are packaged like this:
libreoffice-5.0.2.2/dictionaries/nl_NL/
libreoffice-5.0.2.2/dictionaries/nl_NL/hyph_nl_NL.dic
libreoffice-5.0.2.2/dictionaries/nl_NL/OpenTaal.png
libreoffice-5.0.2.2/dictionaries/nl_NL/nl_NL.dic
libreoffice-5.0.2.2/dictionaries/nl_NL/META-INF/
libreoffice-5.0.2.2/dictionaries/nl_NL/META-INF/manifest.xml
libreoffice-5.0.2.2/dictionaries/nl_NL/description.xml
libreoffice-5.0.2.2/dictionaries/nl_NL/README_NL.txt
libreoffice-5.0.2.2/dictionaries/nl_NL/license_en_EN.txt
libreoffice-5.0.2.2/dictionaries/nl_NL/nl_NL.aff
libreoffice-5.0.2.2/dictionaries/nl_NL/dictionaries.xcu
libreoffice-5.0.2.2/dictionaries/nl_NL/desc_nl_NL.txt
libreoffice-5.0.2.2/dictionaries/nl_NL/licentie_nl_NL.txt
libreoffice-5.0.2.2/dictionaries/nl_NL/desc_en_US.txt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10575
