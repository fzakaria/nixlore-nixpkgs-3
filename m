From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 325 -> 327
Date: Sun, 20 Nov 2016 19:43:16 +0000
Message-ID: <20566.c261800146@nixpkgs.nixlore.dev>
In-Reply-To: <20566@nixpkgs.nixlore.dev>
References: <20566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20566#issuecomment-261800146
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is in `xquartz-system-fonts` which doesn't depend on xterm; if not expected it seems to be unrelated. Unfortunately I don't have an OS X machine available to test with.
