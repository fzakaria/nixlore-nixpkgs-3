From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Mon, 20 Aug 2018 16:41:41 +0000
Message-ID: <29139.c414383139@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414383139
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really convinced this is even the right short-term fix.

I started the mass-rebuild ~36 hours ago and it's probably gonna be another 12 or so until it's done, so I don't even know if it works yet.  I think I need to make a test case instead of testing on a full system.

I'm wondering whether we can set the `PATH` for systemd somehow in one of the early boot scripts, but haven't looked into that any more yet.
