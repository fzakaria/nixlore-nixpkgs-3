From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Fri, 28 Jul 2017 19:12:33 +0000
Message-ID: <27657.c318738946@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318738946
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that wrapper is more visible with `exec`, at least when using `ps`: it makes it so that either `/nix/store/…-gcc-wrapper-…/bin/ld` (the wrapper) or `/nix/store/…-binutils-…/bin/ld` (the linker) is running at any given time (for the same input).
