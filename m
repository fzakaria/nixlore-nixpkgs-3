From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Altcoins - a new category of applications
Date: Mon, 15 Dec 2014 23:24:11 +0000
Message-ID: <5333.c67085879@nixpkgs.nixlore.dev>
In-Reply-To: <5333@nixpkgs.nixlore.dev>
References: <5333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5333#issuecomment-67085879
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis is accusing GCC broken: 

g++: internal compiler error: Killed (program cc1plus)
Please submit a full bug report,
with preprocessed source if appropriate.
See http://gcc.gnu.org/bugs.html for instructions.
make[3]: **\* [init.o] Error 4
make[3]: Leaving directory `/tmp/nix-build-dogecoind-1.8.0.drv-0/dogecoin-1.8.0/src'

There is some way to reconfigure Travis to fix it?
