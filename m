From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 04 Oct 2020 12:25:49 +0000
Message-ID: <84324.rc499241210@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.e50baf22df4c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.e50baf22df4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r499241210
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/icemon/default.nix b/pkgs/applications/networking/icemon/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
> +  buildInputs = [ icecream qtbase libcap_ng lzo zstd libarchive ];
> +
> +  meta = with lib; {

`maintainer`?
