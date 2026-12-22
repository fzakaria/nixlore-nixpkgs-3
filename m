From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Tue, 22 Dec 2026 09:16:58 +0000
Message-ID: <605591.rc5014598262@nixpkgs.nixlore.dev>
In-Reply-To: <605591.patch.39a0968c0c1d@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev> <605591.patch.39a0968c0c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#discussion_r5014598262
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222091658.q3AilsEJo8475ft6F-El73XszFp_GxiD-DdaiseYq4M@z>

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix

this postPatch can go, the package currently fails on aarch64 due to this.
see https://hydra.nixos.org/build/357752927 and https://hydra.nixos.org/build/357797007
