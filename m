From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-push fails on Darwin when build-use-chroot = true
Date: Fri, 22 Apr 2016 05:55:38 +0000
Message-ID: <10853.c213273164@nixpkgs.nixlore.dev>
In-Reply-To: <10853@nixpkgs.nixlore.dev>
References: <10853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10853#issuecomment-213273164
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, Darwin stdenv builds again. Thanks!

However, I'm still building non-sandboxed so I can't say whether this particular issue (i.e., this nix-push issue) is resolved. According to the wiki, Darwin sandboxed builds are known to be broken; is that still the case?
