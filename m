From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 22:56:13 +0000
Message-ID: <58224.rc268457894@nixpkgs.nixlore.dev>
In-Reply-To: <58224.rc268455092@nixpkgs.nixlore.dev>
References: <58224@nixpkgs.nixlore.dev> <58224.rc268455092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58224#discussion_r268457894
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/timespec.patch b/pkgs/os-specific/linux/iputils/timespec.patch
> @@ -0,0 +1,32 @@
> +From b93f74990440a9fdde0238a262839c4f87b4a449 Mon Sep 17 00:00:00 2001
> +From: Will Dietz <w@wdtz.org>
> +Date: Sun, 24 Mar 2019 13:40:16 -0500
> +Subject: [PATCH] tracepath: include fix

Fixes includes so this builds with musl, they regressed on this (looks like style/auto-format tool is responsible?) -- on the other issue I link to the upstream issue I opened about this.
