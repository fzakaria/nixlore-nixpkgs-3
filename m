From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git: 24.0.0-unstable-2026-12-06 -> 24.0.0-unstable-2026-12-20
Date: Mon, 21 Dec 2026 21:45:05 +0000
Message-ID: <602172.c7927622383@nixpkgs.nixlore.dev>
In-Reply-To: <602172@nixpkgs.nixlore.dev>
References: <602172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602172#issuecomment-7927622383
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221214505.qIm0nJEakratJlRyz9RnG4V334-EBlsUAPSnVIEZffU@z>

ah, i think i see. https://github.com/llvm/llvm-project/blob/71eee42711dce62ffbbe0083fc6ab0e92ea65b1b/llvm/test/lit.cfg.py#L681-L684 does this only for x86_64-linux, but with https://github.com/llvm/llvm-project/commit/a31cc2cf8e0ca4f5507756edfd7980a8cb3bac86, i think it's a mismatch between ld.bfd and ld.gold. but that's not a regression here, that's older. sorry for the noise.
