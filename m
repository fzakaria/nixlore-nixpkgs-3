From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-3.4: apply fix CVE CVE-2017-16840
Date: Mon, 27 Nov 2017 23:38:51 +0000
Message-ID: <32126.c347365623@nixpkgs.nixlore.dev>
In-Reply-To: <32126@nixpkgs.nixlore.dev>
References: <32126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32126#issuecomment-347365623
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg seems to fail due to bfc0959511519af01c9f04ff171fd188f81d731d causing 
```
error: attribute ‘homepage’ missing, at /home/andi/…/nixpkgs/pkgs/development/ocaml-modules/cstruct/default.nix:21:10
```
