From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Sat, 01 Feb 2020 07:00:20 +0000
Message-ID: <78994.rc373763198@nixpkgs.nixlore.dev>
In-Reply-To: <78994.rc373762690@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev> <78994.rc373762690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#discussion_r373763198
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/no-dynamic-cc-version-check.patch b/pkgs/os-specific/linux/kernel-headers/no-dynamic-cc-version-check.patch
> @@ -1,32 +1,12 @@
> -diff --git a/Makefile b/Makefile

I have checked that deleting this patch has no effect on the result of `pkgsCross.gnu64.linuxHeaders`, so I've deleted it.
