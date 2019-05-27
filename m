From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acts: init at 1.3
Date: Mon, 27 May 2019 19:28:20 +0000
Message-ID: <54381.rc287869040@nixpkgs.nixlore.dev>
In-Reply-To: <54381.patch.6c2573aa4556@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev> <54381.patch.6c2573aa4556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381#discussion_r287869040
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/acts/default.nix b/pkgs/tools/backup/acts/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "acts";

```suggestion
  pname = "acts";
```
