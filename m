From: "setupminimal" <setupminimal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when installing bumblebee
Date: Sat, 20 Jan 2018 01:18:20 +0000
Message-ID: <30702.c359132542@nixpkgs.nixlore.dev>
In-Reply-To: <30702@nixpkgs.nixlore.dev>
References: <30702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30702#issuecomment-359132542
X-GitHub-Login: setupminimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same fundamental error (`while setting up the build environment: executing ‘/nix/store/mf3jxszrlhzpmv1qraxb88fxnffq8mkr-bash-4.4-p12/bin/bash’: Exec format error`) trying to build glslang on nixos-17.09.

Readelf says that the bash executable is a 32-bit executable, and I'm on a 64-bit system. Any ideas?
