From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Tue, 22 Jan 2019 21:49:03 +0000
Message-ID: <54485.rc249973668@nixpkgs.nixlore.dev>
In-Reply-To: <54485.rc249972538@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev> <54485.rc249972538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#discussion_r249973668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locale-C.patch b/pkgs/development/libraries/glibc/locale-C.patch
> @@ -0,0 +1,3236 @@
> +C.utf-8 locales from https://salsa.debian.org/glibc-team/glibc/blob/49767c9f7de4828220b691b29de0baf60d8a54ec/debian/patches/localedata/locale-C.diff
> +--- /dev/null
> ++++ b/localedata/locales/C

`fetchurl` certainly does work.  All sources are fetched that way even during bootstrapping.
