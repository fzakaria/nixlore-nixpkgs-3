From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Mon, 05 Oct 2020 22:10:52 +0000
Message-ID: <86894.rc499900329@nixpkgs.nixlore.dev>
In-Reply-To: <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.patch.d4b420a9dfc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r499900329
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchurl, makeWrapper, dpkg, luajit, gtk3-x11, SDL2, glib, noto-fonts
> +, nerdfonts, }:

I think it's generally preferred to put this each on their own line. I.e.,

```
{ stdenv
, fetchurl
[...]
```
