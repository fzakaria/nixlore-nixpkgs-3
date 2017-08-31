From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Thu, 31 Aug 2017 17:55:45 +0000
Message-ID: <28053.c326374094@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-326374094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It does
```
$ journalctl -b | grep 'GNOME Shell started'
Aug 31 19:48:38 kaiser org.gnome.Shell.desktop[1637]: GNOME Shell started at Thu Aug 31 2017 19:48:33 GMT+0200 (CEST)
$ gnome-shell --version
GNOME Shell 3.24.3
```
