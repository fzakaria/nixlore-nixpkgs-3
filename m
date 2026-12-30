From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Wed, 30 Dec 2026 06:18:52 +0000
Message-ID: <607676.rc5094986368@nixpkgs.nixlore.dev>
In-Reply-To: <607676.patch.964524390cfb@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev> <607676.patch.964524390cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676#discussion_r5094986368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230061852.NZ3MwTPIq9pzrUd0Xv7qDiJR7_Hh1IiLEcPMUnaFU-g@z>

> diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
> @@ -19,26 +17,19 @@
> [...]
>    };
>  
>    build-system = [ poetry-core ];
>  
> -  optional-dependencies = {
> -    pil = [ pillow ];
> -    png = [ pypng ];
> -    all = [

Why were these removed?
