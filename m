From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skaffold: 0.30.0 -> 0.34.1
Date: Sat, 06 Jul 2019 04:25:27 +0000
Message-ID: <64341.rc300819521@nixpkgs.nixlore.dev>
In-Reply-To: <64341.patch.9941cc3129c1@nixpkgs.nixlore.dev>
References: <64341@nixpkgs.nixlore.dev> <64341.patch.9941cc3129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64341#discussion_r300819521
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
> @@ -2,8 +2,8 @@
>  
>  buildGoPackage rec {
>    name = "skaffold-${version}";

you could change it to `pname =  "skaffold";`
