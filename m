From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Mon, 31 Jul 2017 05:37:30 +0000
Message-ID: <14132.c318972591@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-318972591
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#24249 is caused by an option, now named services.locate.prunePaths, which contains "/nix/store" by default, the issue is closed already.
#24250 is resolved by merged #23152, the issue can be closed.
#17397 is about using updatedb from cli and missing /var/cache directory and needs a decision.
