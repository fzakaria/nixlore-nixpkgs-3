From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kindlegen: init at 2.9
Date: Mon, 29 Aug 2016 02:23:53 +0000
Message-ID: <18057.c243018564@nixpkgs.nixlore.dev>
In-Reply-To: <18057@nixpkgs.nixlore.dev>
References: <18057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18057#issuecomment-243018564
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviewable.io/lgtm.png

---

Reviewed 2 of 2 files at r1.
Review status: all files reviewed at latest revision, 1 unresolved discussion, some commit checks failed.

---

_[pkgs/tools/typesetting/kindlegen/default.nix, line 23 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/18057#-KQJ5XGG_E9UdMgpWCSa:-KQJ5XGG_E9UdMgpWCSb:bnllj9t) ([raw file](https://github.com/nixos/nixpkgs/blob/c08b9b039a5470a8e6f7d557e65b44363de28f14/pkgs/tools/typesetting/kindlegen/default.nix#L23)):_

> ``` Nix
>     "x86_64-cygwin" = "http://kindlegen.s3.amazonaws.com/kindlegen_win32_v${fileVersion}.zip";
>     "i686-cygwin"   = "http://kindlegen.s3.amazonaws.com/kindlegen_win32_v${fileVersion}.zip";
>   }."${stdenv.system}" or (throw "system #{stdenv.system.} is not supported");
> ```
Very thorough! :)

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/18057#-:-KQJ5dJncVPn-0uIJIDX:bg7igkv)_
