From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Fri, 06 Jul 2018 11:32:41 +0000
Message-ID: <43021.c403008115@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-403008115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe upstream docs indicate that we should use `enableLargeConfig` for nix: https://github.com/ivmai/bdwgc/blob/v7.6.6/doc/README.macros#L179

Performance measurements added to the commit message; TL;DR: no change for small-memory cases, less CPU for large-memory cases.
