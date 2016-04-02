From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 02 Apr 2016 15:18:23 +0000
Message-ID: <7701.c204733683@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-204733683
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, at what point do you have a segfault? I'm building `gcc` now (so `binutils`, `glibc` and several others are already finished). One thing that I had to fix was `couldn't find gmp: too old` from some library; fixed by updating bootstrap tools.
