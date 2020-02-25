From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metastore: init at 1.1.2
Date: Tue, 25 Feb 2020 21:15:16 +0000
Message-ID: <80914.rc384130145@nixpkgs.nixlore.dev>
In-Reply-To: <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
References: <80914@nixpkgs.nixlore.dev> <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80914#discussion_r384130145
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/metastore/default.nix b/pkgs/os-specific/linux/metastore/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, libbsd, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.1.2";
> +  pname = "metastore";

please add new line between pname and src.
```suggestion
  pname = "metastore";

```
