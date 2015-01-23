From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixui: include build files
Date: Fri, 23 Jan 2015 16:08:28 +0000
Message-ID: <5917.c71216316@nixpkgs.nixlore.dev>
In-Reply-To: <5917@nixpkgs.nixlore.dev>
References: <5917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5917#issuecomment-71216316
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still failing :sob: https://travis-ci.org/NixOS/nixpkgs/builds/48059604#L463

cannot import ‘/nix/store/jk3vxwh0si3a19bkaqya3gi79nzvxcd5-nixpkgs/pkgs/top-level/node-packages.nix’, since path ‘/nix/store/jk3vxwh0si3a19bkaqya3gi79nzvxcd5-nixpkgs’ is not valid, at "/tmp/nix-build-nixpkgs-tarball-15.05pre1234.abcdef.drv-0/nixpkgs/pkgs/tools/package-management/nixui/node-default.nix":5:18

@edolstra thoughts?
