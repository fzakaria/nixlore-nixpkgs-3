From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Wed, 25 Feb 2026 23:32:32 +0000
Message-ID: <490242.rc2856025977@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#discussion_r2856025977
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260225233232.zerBYbP6llebqARN0NRBckszMhyCfdjnfGM1j1HC8Tk@z>

> diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  zlib,
> +  libxml2,
> +  ncurses,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "torch-mlir";
> +  version = "unstable-2026-02-12";

```suggestion
  version = "0-unstable-2026-02-12";
```
