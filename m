From: "photm5" <photm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] i2p: 0.9.28 -> 0.9.30 (and build wrapper from source) (and for 32bit)
Date: Sat, 17 Jun 2017 14:12:01 +0000
Message-ID: <26662.c309217408@nixpkgs.nixlore.dev>
In-Reply-To: <26662@nixpkgs.nixlore.dev>
References: <26662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26662#issuecomment-309217408
X-GitHub-Login: photm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, the testsuite is only built on 64bit linux.  From looking at the makefile, it is only built, not executed there, so I'll simply disable that.
