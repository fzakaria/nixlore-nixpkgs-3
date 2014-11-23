From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sun, 23 Nov 2014 19:17:22 +0000
Message-ID: <5078.c64130348@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-64130348
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file name `defaultOverrides.nix` seems inconsistent with other file name is the r-modules directory because it uses camel caps rather than dashes. This should probably be called `default-overrides.nix` instead. The same applies to `maskedPackages.nix`, `packagesRequiringX.nix`, etc.

Also, the file `generate_sources.R` should use a hyphen instead of an underscore for consistency.
