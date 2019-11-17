From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-tools: 1.15.0 -> 1.16.1
Date: Sun, 17 Nov 2019 16:50:14 +0000
Message-ID: <69098.c554764459@nixpkgs.nixlore.dev>
In-Reply-To: <69098@nixpkgs.nixlore.dev>
References: <69098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69098#issuecomment-554764459
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the diff, is there any reason to not have `make install BINDIR[...]` in the installPhase?

Hm no I think this is actually needed to install it not into the `$GOPATH/bin`
