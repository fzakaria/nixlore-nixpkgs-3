From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Fri, 20 Nov 2015 08:47:14 +0000
Message-ID: <11126.c158327250@nixpkgs.nixlore.dev>
In-Reply-To: <11126@nixpkgs.nixlore.dev>
References: <11126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11126#issuecomment-158327250
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now finished testing this against staging (i.e. the tree exactly as in this pull request) as well, both the native and cross builds, with the same positive results. Again, darwin wasn't tested as I don't have the hardware to do so, but given that the native build is untouched, I cannot see a reason this would cause any problems.
