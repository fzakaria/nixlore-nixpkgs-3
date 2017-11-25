From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap.*: increase timeouts
Date: Sat, 25 Nov 2017 11:10:46 +0000
Message-ID: <32020.c346934040@nixpkgs.nixlore.dev>
In-Reply-To: <32020@nixpkgs.nixlore.dev>
References: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020#issuecomment-346934040
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found [one](https://nix-cache.s3.amazonaws.com/log/181hx8784cbgr5x6hr90jc99c7v9wib1-vm-test-run-keymap-colemak.drv), but I'm not quite sure whether increasing the timeout to 100 seconds would help here.

At least when looking at the kernel time stamps, it doesn't look like it's a problem with build machine load.
