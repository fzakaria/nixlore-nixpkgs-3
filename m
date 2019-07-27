From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxctl: init at 1.13.1
Date: Sat, 27 Jul 2019 00:52:51 +0000
Message-ID: <65433.rc307946269@nixpkgs.nixlore.dev>
In-Reply-To: <65433.patch.9a494e80f137@nixpkgs.nixlore.dev>
References: <65433@nixpkgs.nixlore.dev> <65433.patch.9a494e80f137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65433#discussion_r307946269
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxctl/default.nix b/pkgs/applications/networking/cluster/fluxctl/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "kubernetes-fluxctl-${version}";

```suggestion
  pname = "kubernetes-fluxctl";
```
