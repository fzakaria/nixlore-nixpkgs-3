From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Fri, 26 Apr 2019 14:50:14 +0000
Message-ID: <59963.rc278982385@nixpkgs.nixlore.dev>
In-Reply-To: <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r278982385
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "28";
> +  name = "pforth";

```suggestion
  pname = "pforth";
```
