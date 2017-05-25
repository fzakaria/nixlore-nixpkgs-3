From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pycharm: 2017.1 -> 2017.1.2 -> 2017.1.3 [release 17.03]
Date: Thu, 25 May 2017 11:42:17 +0000
Message-ID: <25996.c303990321@nixpkgs.nixlore.dev>
In-Reply-To: <25996@nixpkgs.nixlore.dev>
References: <25996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25996#issuecomment-303990321
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: PyCharm was recently updated to 2017.1.3, so this PR is a little bit outdated ;) Even more so if s/idea/jetbrains/ is going to get cherry-picked into `release-17.03` - if this is the case, this PR should be closed.

I'll make a new PR for 2017.1.3, against the `master` branch in some minutes. ~~Currently testing it.~~ Done: https://github.com/NixOS/nixpkgs/pull/26088

If anyone's going to work on PyCharm, please consider checking it out as well.

----

Either way, what I'm worried about is that 2017.1 tarball is not available anymore so I had to comment out `idea.pycharm-professional` from my `configuration.nix`'s `environment.systemPackages`. 17.03 needs an update.
