From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: patch for some more CVEs, fix patch urls
Date: Sun, 06 Nov 2016 10:29:10 +0000
Message-ID: <20206.c258672210@nixpkgs.nixlore.dev>
In-Reply-To: <20206@nixpkgs.nixlore.dev>
References: <20206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20206#issuecomment-258672210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- A security mass rebuild is ongoing on staging already (due to `gnutar`), so we should add it there.
- I'm getting hash mismatches on the patches; I assume you simply used `nix-prefetch-url https://....`, disregarding the cleanup done by `fetchpatch`. BTW, these patches don't seem generated on-demand so `fetchpatch` isn't really useful over `fetchurl`.
