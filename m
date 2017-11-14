From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.15.0.1 -> 0.15.1
Date: Tue, 14 Nov 2017 15:57:53 +0000
Message-ID: <31625.c344304552@nixpkgs.nixlore.dev>
In-Reply-To: <31625@nixpkgs.nixlore.dev>
References: <31625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31625#issuecomment-344304552
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `hexdump` is provided by `untillinux` on `stdenv.isLinux`.  I don't have a MacOSX system to test on, but I'm guessing it hasn't been building for a while.

Edit: yes it has been broken for a long time: https://hydra.nixos.org/job/nixpkgs/trunk/altcoins.bitcoind.x86_64-darwin/all
