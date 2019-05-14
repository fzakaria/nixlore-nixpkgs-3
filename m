From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Tue, 14 May 2019 23:44:34 +0000
Message-ID: <61509.c492450622@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492450622
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to be clear: not every package necessarily goes by the things I said before, obviously you have to use your own judgement.

In my opinion? llvmPackages_4 simply isn't worth the cost of keeping around -- maintenance cost, build time cost, etc -- for what it offers. The cost of a 10 line C program or whatever is vastly smaller than a multi-million line project to maintain, debug, ship to users, etc. I am also certainly guilty of being overzealous in shipping small, probably-not-very-useful packages upstream, but on the other hand most of these *do not* have extremely burdensome build time/maintenance requirements (and for others, I have it on a TODO to get rid of some of my older unmaintained ones, as well).
