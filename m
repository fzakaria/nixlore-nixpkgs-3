From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 19:56:20 +0000
Message-ID: <43040.rc200194881@nixpkgs.nixlore.dev>
In-Reply-To: <43040.patch.620238009444@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev> <43040.patch.620238009444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#discussion_r200194881
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/make-apple-frameworks-optional.patch b/pkgs/development/libraries/libuv/make-apple-frameworks-optional.patch
> @@ -0,0 +1,176 @@
> +From 6d03644817fb263489dc9fdf550bf1fac274fd8f Mon Sep 17 00:00:00 2001

I'd fatchpatch this.
