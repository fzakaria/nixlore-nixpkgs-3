From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update Firefox to 72.0.1, Firefox ESR to 68.4.1 to fix a security vulnerability exploited in the wild (CVE-2019-17026)
Date: Thu, 09 Jan 2020 19:17:44 +0000
Message-ID: <77361.c572712011@nixpkgs.nixlore.dev>
In-Reply-To: <77361@nixpkgs.nixlore.dev>
References: <77361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77361#issuecomment-572712011
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stefano-m The bump to `68.4.1esr` happened in 204d32a746f70cb8be163a98e0d6ec7f2c8b9ee4 (master) and 1cedf06c0953419b3cfb263b96fc82b872437bfd (19.09 backport).

I'd consider whole 19.03 as insecure by now, but feel free to open a PR marking firefox explicitly, too.

While at it, could you take a look at `firefox-esr-60`? Are there any backports for it? Should we mark it as insecure on master and 19.09, too? What's the reason we're still shipping that in first place?
