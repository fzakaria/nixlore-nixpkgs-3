From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oraclejdk7: add missing dependencies
Date: Fri, 31 Jan 2014 04:59:07 +0000
Message-ID: <1636.c33761904@nixpkgs.nixlore.dev>
In-Reply-To: <1636@nixpkgs.nixlore.dev>
References: <1636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1636#issuecomment-33761904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

look like it's for JavaFX support,  I once test fx with the env below:

```
LD_LIBRARY_PATH = with xlibs; makeLibraryPath [
      glib freetype fontconfig atk pango cairo gdk_pixbuf gtk2
      alsaLib libxslt libxml2 ffmpeg_0_10
      libXxf86vm mesa
];
```
