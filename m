From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 02:18:43 +0000
Message-ID: <513841.rc3524179877@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3341995861@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3341995861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524179877
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705021843.Z5n-baduocb-L3nyxLqT1EHs5GjE_245YSM6Td8KMZs@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +  xrt-amdxdna-plugin = stdenv.mkDerivation {
> +    pname = "xrt-amdxdna-plugin";
> +    version = xrt.version;
> +
> +    src = fetchFromGitHub {
> +      owner = "amd";
> +      repo = "xdna-driver";
> +      tagv = xrt.version;

Suggestion applied, thank you
