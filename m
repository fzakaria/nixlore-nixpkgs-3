From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: Support build on macOS
Date: Mon, 20 Apr 2020 11:14:57 +0000
Message-ID: <85603.rc411294551@nixpkgs.nixlore.dev>
In-Reply-To: <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
References: <85603@nixpkgs.nixlore.dev> <85603.patch.faf984d12de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85603#discussion_r411294551
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,4 +1,17 @@
> [...]
> +    libuuid,
> +    python3,
> +    iasl,
> +    bc,
> +    clang_9,
> +    llvmPackages_9,
> +    overrideCC,
> +    lib,

nitpick, two spaces.
