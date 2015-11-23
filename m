From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: 0.12 -> 0.13 update broken
Date: Mon, 23 Nov 2015 19:48:02 +0000
Message-ID: <11224.c159042657@nixpkgs.nixlore.dev>
In-Reply-To: <11224@nixpkgs.nixlore.dev>
References: <11224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11224#issuecomment-159042657
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the `xauth` errors are, but I'm assuming they're the problem. I suspect that `sddm` has some hidden state, since it works correctly in a VM (a clean install). I'll try cleaning out `/tmp` etc.
