From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: hackish script to compare JSON from Guix and Nix
Date: Fri, 26 May 2017 13:01:10 +0000
Message-ID: <26105.rc118696601@nixpkgs.nixlore.dev>
In-Reply-To: <26105.rc118642374@nixpkgs.nixlore.dev>
References: <26105@nixpkgs.nixlore.dev> <26105.rc118642374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26105#discussion_r118696601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-guix-correlate.py b/maintainers/scripts/nix-guix-correlate.py
> @@ -0,0 +1,81 @@
> +#!/usr/bin/python

`/usr/bin/env python` should work OK, I believe, though it seems better to explicitly state python2 or python3.

Both ways &ndash; maintainers/scripts/* and actual package &ndash; seem OK to me.  It does seem targeted mainly on nixpkgs (or guix) contributors.
