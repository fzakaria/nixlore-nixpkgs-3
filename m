From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Thu, 18 Jul 2019 18:33:17 +0000
Message-ID: <64962.c512935115@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#issuecomment-512935115
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-DCMAKE_CXX_COMPILER=clang++` I think this is your issue, it's using a compiler that will use the c++ stdlib which is why you can't find `<stdio.h>` because in libstdc++ this is `<cstdio.h>`
>

I believe that's the default compiler on Darwin, which can be overridden of course. However, it also says that `CMAKE_CXX_COMPILER` was not used by this project, so :man_shrugging:

> I feel asleep yesterday and wasn't able to get around to doing my own testing. :(

No worries, thank you for helping me out with this one.
