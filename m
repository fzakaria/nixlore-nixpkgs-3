From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Tue, 22 Aug 2023 22:36:20 +0000
Message-ID: <18995.c1689015291@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1689015291
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand why this issue is closed. NixOS binaries are almost always significantly different from Ubuntu/etc binaries. This is an issue for systems programmers (and for people in an Operating Systems class like me). At the very least we need an opt-out/escape hash especially in `nix-shell`.

EDIT: This is taking into consideration `hardeningDisable` and `NIX_HARDENING_ENABLE`
