From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Thu, 31 Oct 2019 10:57:13 +0000
Message-ID: <72312.rc341073081@nixpkgs.nixlore.dev>
In-Reply-To: <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev> <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#discussion_r341073081
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pkgdiff/default.nix b/pkgs/tools/misc/pkgdiff/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, perl, wdiff }:
> +stdenv.mkDerivation rec{
> +  version = "1.7.2";
> +  name = "pkdiff-${version}";

```suggestion
  pname = "pkgdiff";
```
with a **g** to be consistent with upstream name
