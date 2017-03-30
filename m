From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] rpm: 4.13.0-rc1 -> 4.13.0.1
Date: Thu, 30 Mar 2017 12:36:19 +0000
Message-ID: <24421.c290397358@nixpkgs.nixlore.dev>
In-Reply-To: <24421@nixpkgs.nixlore.dev>
References: <24421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24421#issuecomment-290397358
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails with 
> tools/sepdebugcrcfix.c:31:17: fatal error: bfd.h: No such file or directory
compilation terminated.
make[2]: *** [Makefile:1132: tools/sepdebugcrcfix.o] Error 1
