From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Structured maintainers
Date: Thu, 16 Nov 2017 12:26:09 +0000
Message-ID: <31739.rc151399302@nixpkgs.nixlore.dev>
In-Reply-To: <31739@nixpkgs.nixlore.dev>
References: <31739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31739#discussion_r151399302
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1,4 +1,4 @@
> -{ lib }:
> +{ lib, ... }:

Why is this needed? `...` considered harmful.
