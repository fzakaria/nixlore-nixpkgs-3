From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sun, 23 Nov 2014 19:29:42 +0000
Message-ID: <5078.c64130791@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-64130791
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `maskedPackages.nix` file seems redundant. Nixpkgs usually adds at attribute `meta.broken = true` to packages that are known to fail to compile. IMHO adding that attribute via the overrides file would be preferable over having a separate file for this purpose.
