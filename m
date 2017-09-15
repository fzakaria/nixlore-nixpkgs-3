From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager: 1.6.2 -> 1.8.2
Date: Fri, 15 Sep 2017 05:20:35 +0000
Message-ID: <29375.c329684221@nixpkgs.nixlore.dev>
In-Reply-To: <29375@nixpkgs.nixlore.dev>
References: <29375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29375#issuecomment-329684221
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch seems to help. with-distro and with-libsoup flags seem useless now (`configure: WARNING: unrecognized options: --with-distro, --with-libsoup` )
https://github.com/teto/nixpkgs/commit/486e61d46994fd4cf514f8e635c43fb203994edf

There is  another problem I don't know how to fix
```
config.status: executing po/stamp-it commands
config.status: error: po/Makefile.in.in was not created by intltoolize.
```
