From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 09 Dec 2026 09:29:42 +0000
Message-ID: <513841.rc4854330736@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708080481@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708080481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4854330736
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209092942.c_ktcI7BSPUJIfEYPH0hUe2lpTtjAf8jO2K_ZuEFlD0@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,143 @@
> [...]
> +  protobuf,
> +  systemd,
> +  libsystemtap,
> +}:
> +
> +let
> +  # Build the NPU-aware plugin
> +  xrt-amdxdna-plugin = stdenv.mkDerivation {

Done, the plugin is now its own top-level package: `xrt-amdxdna-plugin`.
