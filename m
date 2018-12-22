From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Sat, 22 Dec 2018 01:50:00 +0000
Message-ID: <52439.c449536482@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-449536482
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NorfairKing That's right, I also think that (https://github.com/xianyi/OpenBLAS/issues/1923#issuecomment-448715395).

We should `gdb` your failure, so we can see where it is; in the case of OpenBLAS `gdb` showed the error location precisely. Let me know when you have time.
