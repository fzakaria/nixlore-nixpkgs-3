From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv7l-linux: add a beagleboard.org kernel + platform.
Date: Thu, 09 Nov 2017 07:25:34 +0000
Message-ID: <31110.c343069237@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110#issuecomment-343069237
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I made the suggested fixes, including updating the existing `beaglebone` platform so that it depends on the `linux_beagleboard` kernel by way of the `bb.org_defconfig`.

I normally don't need to amend a PR, so I just pushed the changes on top of the original ones, which makes this kind of messy; but I think you all can fix that on your end when you merge it, right? Or do I need to rebase?
