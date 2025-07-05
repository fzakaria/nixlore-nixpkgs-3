From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:48:51 +0000
Message-ID: <371092.rc2187029313@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.23cb800370ec@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.23cb800370ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187029313
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705094851.AHeu9rcufvAA7oiY35cuBplqd05vdPae0UDyTZM2axA@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8127,8 +8127,6 @@ with pkgs;
>    libc =
>      let
>        inherit (stdenv.hostPlatform) libc;
> -      # libc is hackily often used from the previous stage. This `or`
> -      # hack fixes the hack, *sigh*.

Why remove this comment?
