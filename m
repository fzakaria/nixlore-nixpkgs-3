From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.examples.nix: fix documentation example
Date: Sat, 27 Oct 2018 13:05:34 +0000
Message-ID: <49255.c433618637@nixpkgs.nixlore.dev>
In-Reply-To: <49255@nixpkgs.nixlore.dev>
References: <49255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49255#issuecomment-433618637
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @nlewo is this what you were going for in the example?  It looks like the nix tools are not usable in the container anyways, for want of build users -- but this at least gets you into the container and lets you poke around at the filesystem with the store.
