From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Tue, 23 Jul 2019 11:08:54 +0000
Message-ID: <64565.c514164640@nixpkgs.nixlore.dev>
In-Reply-To: <64565@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#issuecomment-514164640
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Thanks for the review -- I've made the changes you (and, re: avoiding the fork, also @marsam) requested.

Just let me know if anything else seems worth patching up.  In particular, I added a manual `installPhase` definition to account for the lack of a phony `install` target in the canonical repo's Makefile, and I wouldn't be surprised if there were some more idiomatic way of handling that.
