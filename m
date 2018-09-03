From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Mon, 03 Sep 2018 18:09:01 +0000
Message-ID: <45571.c418171472@nixpkgs.nixlore.dev>
In-Reply-To: <45571@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#issuecomment-418171472
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, this breaks building `gnome3` attribute set:

```
$ nix-build -A gnome3
error: gconf is deprecated since 2009 and has been removed from the package set. Use gnome2.GConf instead. For more details see https://github.com/NixOS/nixpkgs/pull/43268
```
