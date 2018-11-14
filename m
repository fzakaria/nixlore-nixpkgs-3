From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update metadata to reflect uncompyle6 and xdis relicensing to GPL (v3 and v2 respectively)
Date: Wed, 14 Nov 2018 01:22:32 +0000
Message-ID: <47578.c438502079@nixpkgs.nixlore.dev>
In-Reply-To: <47578@nixpkgs.nixlore.dev>
References: <47578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47578#issuecomment-438502079
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: Hi! Sorry it took so long until someone looked at your PR.

During this time, the packages all ended up being updated to at least the same version.

 * [pkgs/development/python-modules/uncompyle6/default.nix](https://github.com/NixOS/nixpkgs/blob/2e18ba6c5af5d35e04ed71dac232f2469458c78c/pkgs/development/python-modules/uncompyle6/default.nix#L14)
 * [pkgs/development/python-modules/xdis/default.nix](https://github.com/NixOS/nixpkgs/blob/2e18ba6c5af5d35e04ed71dac232f2469458c78c/pkgs/development/python-modules/xdis/default.nix#L11)
 * [pkgs/development/python-modules/spark_parser/default.nix](https://github.com/NixOS/nixpkgs/blob/7c2babf84c415c6cdce1538b0b259007e4e319fc/pkgs/development/python-modules/spark_parser/default.nix#L10)

Though, I am selfish, and I see some good work in there:

> Note that upstream moved to GPLv3 for uncompyle6 and GPLv2 for xdis within this span of releases.

Could you either open a new PR, or update this one with that change? (And anything else of worth I could have missed from your PR.)

Thanks for your contribution, even though it slipped behind a bit.
