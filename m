From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 09:38:30 +0000
Message-ID: <56227.c470866360@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-470866360
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked "lib: add showWarnings", "pkgs/top-level: check types of nixpkgs.config" and " pkgs/top-level/stage.nix: don't override `overlays` and `config` in `nixpkgsFun`" for now (first 3 commits). I'm slowly reviewing rest.

This introduced module system to nixpkgs config. Looking through this PR, I find it reasonable.
