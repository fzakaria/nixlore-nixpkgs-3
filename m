From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Fri, 23 Nov 2018 18:47:17 +0000
Message-ID: <49915.c441302426@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#issuecomment-441302426
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b build with jemalloc is author suggestion. Source package have very conservative defaults, to reduce build dependencies. Author himself build deb/rpm/freebsd packages with jemalloc (and hyperscan on x86_64).  Hyperscan looks good on runtime, but take ~1.5 hours to build, so I move it to option.

other suggestions taken in acocunt, will update PR today later or tomorrow
