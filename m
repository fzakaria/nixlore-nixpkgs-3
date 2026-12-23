From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-gamecube-loader: init at 0-unstable
Date: Wed, 23 Dec 2026 14:13:52 +0000
Message-ID: <459082.rc5033731012@nixpkgs.nixlore.dev>
In-Reply-To: <459082.rc3470989526@nixpkgs.nixlore.dev>
References: <459082@nixpkgs.nixlore.dev> <459082.rc3470989526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459082#discussion_r5033731012
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-gamecube-loader/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  gradle,
> +  ghidra,
> +  buildGhidraExtension,
> +}:
> +buildGhidraExtension (finalAttrs: {
> +  pname = "ghidra-gamecube-loader";
> +  version = "0-unstable";

Still interested in maintaining this?
