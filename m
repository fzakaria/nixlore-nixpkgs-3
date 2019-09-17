From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [gmp] Fix shared windows cross compilation
Date: Tue, 17 Sep 2019 21:39:53 +0000
Message-ID: <68400.c532412973@nixpkgs.nixlore.dev>
In-Reply-To: <68400@nixpkgs.nixlore.dev>
References: <68400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68400#issuecomment-532412973
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell gmp on mingw32 should work on master:

https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingw32.gmp.x86_64-linux

and

https://hydra.nixos.org/job/nixpkgs/cross-trunk/crossMingwW64.gmp.x86_64-linux
