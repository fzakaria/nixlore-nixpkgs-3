From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vegeta: init at 12.7.0
Date: Thu, 28 Nov 2019 19:50:08 +0000
Message-ID: <74115.rc351914794@nixpkgs.nixlore.dev>
In-Reply-To: <74115.patch.942dc2409506@nixpkgs.nixlore.dev>
References: <74115@nixpkgs.nixlore.dev> <74115.patch.942dc2409506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74115#discussion_r351914794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vegeta/default.nix b/pkgs/tools/networking/vegeta/default.nix
> @@ -0,0 +1,24 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "vegeta";
> +  version = "12.7.0";
> +
> +  goPackagePath = "github.com/tsenart/vegeta";
> +  modSha256 = "1wzx9588hjzxq65fxi1zz9xpsw33qq41hpl0j2f077g4m8yxahv5";

I most commonly see this come after src. 

otherwise, diff LGTM
