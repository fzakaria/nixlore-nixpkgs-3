From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.17.14 -> 2.17.20 & Python: 2.7 -> 3.6
Date: Wed, 19 Dec 2018 16:06:52 +0000
Message-ID: <52529.rc242975284@nixpkgs.nixlore.dev>
In-Reply-To: <52529.patch.828eb2c2a621@nixpkgs.nixlore.dev>
References: <52529@nixpkgs.nixlore.dev> <52529.patch.828eb2c2a621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52529#discussion_r242975284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, python
> +{ lib, python36, python27

Can't we just use `python3`? Seems like upstream supports 3.7: https://github.com/Flexget/Flexget/commit/69216697d3513132bcfa25b7838caf758929b342
