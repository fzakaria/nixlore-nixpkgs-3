From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit build failed with systemd-216
Date: Mon, 25 Aug 2014 07:41:41 +0000
Message-ID: <3775.c53236002@nixpkgs.nixlore.dev>
In-Reply-To: <3775@nixpkgs.nixlore.dev>
References: <3775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3775#issuecomment-53236002
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
building polkit.8
/nix/store/r40dkmjvckcjykilsbxwblqdb3nsdw52-libxslt-1.1.28/bin/xsltproc -nonet --stringparam man.base.url.for.relative.links /nix/store/lpfwp5qrgjjxp78g9i42g4qzrr7hxszl-polkit-0.112/share/gtk-doc/html/polkit-1/ --xinclude http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl polkit.xml
I/O error : Attempt to load network entity http://www.oasis-open.org/docbook/xml/4.1.2/docbookx.dtd
polkit.xml:5: warning: failed to load external entity "http://www.oasis-open.org/docbook/xml/4.1.2/docbookx.dtd"
]>
  ^
Error: no ID for constraint linkend: polkitd.8.
```

but then the build continues anyway.
