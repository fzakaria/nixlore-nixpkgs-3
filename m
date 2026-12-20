From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: fix libgamemodeauto error, modernize
Date: Sun, 20 Dec 2026 22:54:32 +0000
Message-ID: <605087.rc4995445726@nixpkgs.nixlore.dev>
In-Reply-To: <605087.rc4995373045@nixpkgs.nixlore.dev>
References: <605087@nixpkgs.nixlore.dev> <605087.rc4995373045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605087#discussion_r4995445726
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
> @@ -2,25 +2,31 @@
> [...]
> +  ninja,
>    nix-update-script,
> +  pkg-config,
> +  pkgsi686Linux,
> +  procps,
> +  systemdLibs,
> +  testers,
> +  versionCheckHook,

Should be resolved. Please let me know if I should change it further.
