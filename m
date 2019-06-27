From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: init at 0.3.5
Date: Thu, 27 Jun 2019 16:02:56 +0000
Message-ID: <63855.rc298253844@nixpkgs.nixlore.dev>
In-Reply-To: <63855.patch.7286cf1de5e7@nixpkgs.nixlore.dev>
References: <63855@nixpkgs.nixlore.dev> <63855.patch.7286cf1de5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63855#discussion_r298253844
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "ygdrassil";

```suggestion
  pname = "yggdrasil";
```
