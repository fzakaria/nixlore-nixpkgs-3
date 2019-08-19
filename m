From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sortmerna: init at 3.0.3
Date: Mon, 19 Aug 2019 09:27:49 +0000
Message-ID: <64669.rc315117070@nixpkgs.nixlore.dev>
In-Reply-To: <64669.rc315005326@nixpkgs.nixlore.dev>
References: <64669@nixpkgs.nixlore.dev> <64669.rc315005326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64669#discussion_r315117070
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sortmerna/default.nix b/pkgs/applications/science/biology/sortmerna/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0zx5fbzyr8wdr0zwphp8hhcn1xz43s5lg2ag4py5sv0pv5l1jh76";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "CMakeInstallPrefix.patch";
> +      url="https://github.com/biocore/sortmerna/commit/4d36d620a3207e26cf3f588d4ec39889ea21eb79.patch";

Thanks! fixed.
