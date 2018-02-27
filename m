From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build -A swift BUILD FAILS
Date: Tue, 27 Feb 2018 01:19:37 +0000
Message-ID: <35689.c368712130@nixpkgs.nixlore.dev>
In-Reply-To: <35689@nixpkgs.nixlore.dev>
References: <35689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35689#issuecomment-368712130
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug report: https://bugs.swift.org/browse/SR-4838 -- maybe that patch'd do the trick?

And elsewhere on the internet: https://github.com/spack/spack/pull/5239/files

Patch seems reasonable, and would be preferable to using gcc6 (esp if we need to build clang using gcc6 as well...).
