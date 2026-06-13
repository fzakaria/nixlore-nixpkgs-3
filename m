From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:57:07 +0000
Message-ID: <513364.rc3408664805@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408664805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613215707.1N315qBCsM-umvAPYzhbZGJ0e6M9njdCar5pptIL5DU@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    Whether to compile the user-space implementation for use on Linux with PREEMPT_RT. See
> +    https://linuxcnc.org/docs/html/code/building-linuxcnc.html#_building_for_run_in_place for more
> +    details.
> +  */
> +  enableUspace ? true,
> +
> +  /*
> +    LinuxCNC uses a couple of executable files with the setuid bit set to elevate privileges. It

Can't we patch in code?
