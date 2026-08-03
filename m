From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 03 Aug 2026 22:23:19 +0000
Message-ID: <513841.rc3708084847@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3708084847
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260803222319.ZzBA8Nbi5ZkEl3pn7LohJicCnyrJia-wxYA8pbideig@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "amd";
> +      repo = "xdna-driver";
> +      tag = xrt.version;

And opt xrt out from auto update, and add comments near the xrt version = saying this should be updated together with it.
