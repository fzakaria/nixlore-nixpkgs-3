From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.libchamplain: 0.12.19 -> 0.12.20
Date: Sat, 02 Nov 2019 13:06:47 +0000
Message-ID: <72560.c549042097@nixpkgs.nixlore.dev>
In-Reply-To: <72560@nixpkgs.nixlore.dev>
References: <72560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72560#issuecomment-549042097
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ ~/Projects/what-changed/changelogs.py libchamplain 0.12.19 0.12.20
libchamplain 0.12.20 (2019-10-28)
=================================

Stable release

Changes:

* Remove autotools-based build and all the related files (Jiří Techet)
* Fix gtk-doc module name (Mart Raudsepp)
* Add missing gdk required dependency (Mart Raudsepp)
* Make the build reproducible (Chris Lamb)
```
