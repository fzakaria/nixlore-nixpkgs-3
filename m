From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zplug: init at 2.4.2.
Date: Mon, 12 Aug 2019 11:08:52 +0000
Message-ID: <66508.rc312873088@nixpkgs.nixlore.dev>
In-Reply-To: <66508.patch.7cae4bd5b419@nixpkgs.nixlore.dev>
References: <66508@nixpkgs.nixlore.dev> <66508.patch.7cae4bd5b419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66508#discussion_r312873088
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplug/default.nix b/pkgs/shells/zsh/zplug/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.3.4";
> +  name = "zplug-${version}";

```suggestion
  pname = "zplug";
```

Please consider using ``pname``.
