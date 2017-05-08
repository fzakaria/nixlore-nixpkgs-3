From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symlink available commands to bin
Date: Mon, 08 May 2017 00:56:05 +0000
Message-ID: <25322.c299748810@nixpkgs.nixlore.dev>
In-Reply-To: <25322@nixpkgs.nixlore.dev>
References: <25322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25322#issuecomment-299748810
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Nix" way to do this is to avoid these paths.```#!/usr/bin/env $bin``` should work in all cases.

You definitely can set up a symlink from /bin to /run/current-system/sw/bin but you could also just use the current-system path. Either way though there's probably a better way that doesn't involve hard coding a path.
