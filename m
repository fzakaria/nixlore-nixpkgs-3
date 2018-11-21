From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 16:28:25 +0000
Message-ID: <50881.c440728007@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-440728007
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gettext is being used to produce some appstream data: https://hydra.nixos.org/build/84539462/log
which includes translations:
```
cat $(nix eval nixpkgs.cantarell-fonts --raw)/share/appdata/org.gnome.cantarell.metainfo.xml
```
