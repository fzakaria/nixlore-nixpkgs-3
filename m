From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:15:50 +0000
Message-ID: <58997.rc272505832@nixpkgs.nixlore.dev>
In-Reply-To: <58997.rc272497766@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev> <58997.rc272497766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#discussion_r272505832
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/CVE-2018-18751.patch b/pkgs/development/libraries/gettext/CVE-2018-18751.patch
> @@ -0,0 +1,132 @@
> +From dce3a16e5e9368245735e29bf498dcd5e3e474a4 Mon Sep 17 00:00:00 2001

I tried it w/ fetchpatch and that seems to work... could this bite somewhere else unobviously?
