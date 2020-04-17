From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 22:23:05 +0000
Message-ID: <85334.rc410497697@nixpkgs.nixlore.dev>
In-Reply-To: <85334.rc410464791@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.rc410464791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410497697
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0007-Add-some-NixOS-specific-unit-directories.patch b/pkgs/os-specific/linux/systemd/0007-Add-some-NixOS-specific-unit-directories.patch
> @@ -0,0 +1,107 @@
> [...]
> +Date: Fri, 19 Dec 2014 14:46:17 +0100
> +Subject: [PATCH 07/27] Add some NixOS-specific unit directories
> +
> +Look in /nix/var/nix/profiles/default/lib/systemd for units provided
> +by packages in the default (system-wide) profile, and in
> +/etc/systemd-mutable/system for persistent, mutable units (not
> +recommended).
> +

Let's do this in a follow-up PR, no need to open that discussion thread here.
