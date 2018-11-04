From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acgtk: 1.3.1 -> 1.5.0
Date: Sun, 04 Nov 2018 07:07:14 +0000
Message-ID: <49728.c435647342@nixpkgs.nixlore.dev>
In-Reply-To: <49728@nixpkgs.nixlore.dev>
References: <49728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49728#issuecomment-435647342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49728&attempt_id=69b2322d-5c91-47a0-8ecb-fed0a4d11b40)

Attempted: acgtk

Partial log (click to expand)
```
shrinking /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/bin/acg
shrinking /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/utilsLib/utilsLib.cmxs
shrinking /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/logic/logic.cmxs
shrinking /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/datalogLib/datalogLib.cmxs
shrinking /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/lib/ocaml/4.06.1/site-lib/acgtkLib/acgData/acgData.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/lib  /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0/bin
patching script interpreter paths in /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0
checking for references to /build in /nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0...
/nix/store/5w6dw73irpyanjsn86bgrr6cd8n3qb0l-acgtk-1.5.0
```
