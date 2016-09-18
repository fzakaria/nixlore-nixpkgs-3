From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: docbook2mdoc, texi2mdoc & pod2mdoc
Date: Sun, 18 Sep 2016 01:03:58 +0000
Message-ID: <18714.c247817376@nixpkgs.nixlore.dev>
In-Reply-To: <18714@nixpkgs.nixlore.dev>
References: <18714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18714#issuecomment-247817376
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis false negative: `nix-build ./pkgs/top-level/release.nix --attr tarball --show-trace` is failing with, or without this PR's commits.
