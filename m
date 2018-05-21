From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2: fix build with llvm 5.0.2 [18.03]
Date: Mon, 21 May 2018 04:15:20 +0000
Message-ID: <40672.c390548695@nixpkgs.nixlore.dev>
In-Reply-To: <40672@nixpkgs.nixlore.dev>
References: <40672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40672#issuecomment-390548695
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like they are now preferring to use CMake. Would it be possible to just use that instead of Makefile.unix? Not sure if possible but might be worth looking into.
