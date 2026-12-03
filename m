From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] substitute: enable strictDeps, structuredAttrs, deprecate, clean up
Date: Thu, 03 Dec 2026 15:47:27 +0000
Message-ID: <593818.c7383737351@nixpkgs.nixlore.dev>
In-Reply-To: <593818@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#issuecomment-7383737351
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203154727.GbuCVIvrA7doCrw55RE-egcg7JGHpFhA5p9khfjHGt8@z>

Only two call sites remain in nixpkgs: `binutils-unwrapped_2_38` (~which hopefully [can be removed soon altogether](https://github.com/NixOS/nixpkgs/pull/576066#issuecomment-7309324852)~ https://github.com/NixOS/nixpkgs/pull/598638), and `nixos/modules/system/boot/systemd/coredump.nix`, which does not allow for the form `@...@` in its current state.
