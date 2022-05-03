From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc missing: Deprecation process
Date: Tue, 03 May 2022 10:14:07 +0000
Message-ID: <64296.c1115939708@nixpkgs.nixlore.dev>
In-Reply-To: <64296@nixpkgs.nixlore.dev>
References: <64296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64296#issuecomment-1115939708
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I documented deprecating packages here: https://github.com/NixOS/nixpkgs/pull/116475/files

There is no documentation for options yet. A bit can be learned from the review requirements: https://nixos.org/manual/nixpkgs/unstable/#reviewing-contributions-module-updates

There is `mkRenamedOptionModule` and `mkRemovedOptionModule` with documentation in the code.

https://github.com/NixOS/nixpkgs/blob/b52821ffba4bf85a826cbddb1ea450a138111945/lib/modules.nix#L980-L1006

Here is an example of an option being deprecated: https://github.com/NixOS/nixpkgs/commit/3485204442e6f97ee13bfbc41a8b244433309bce
