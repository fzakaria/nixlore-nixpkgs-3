From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing 4.14-rc2 -> 4.15-rc1
Date: Tue, 28 Nov 2017 11:05:49 +0000
Message-ID: <32137.rc153459789@nixpkgs.nixlore.dev>
In-Reply-To: <32137.rc153458192@nixpkgs.nixlore.dev>
References: <32137@nixpkgs.nixlore.dev> <32137.rc153458192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32137#discussion_r153459789
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -1,4 +1,6 @@
>  { runCommand, nettools, bc, perl, gmp, libmpc, mpfr, kmod, openssl
> +, libelf ? null
> +, eject ? null

Yeah, makes sense. Building the new version.
