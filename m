From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc and gdb: fix clang build
Date: Wed, 09 Aug 2017 19:36:07 +0000
Message-ID: <28050.c321359222@nixpkgs.nixlore.dev>
In-Reply-To: <28050@nixpkgs.nixlore.dev>
References: <28050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28050#issuecomment-321359222
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 apparently this doesn't really work.

```sh
gcc -o hello hello.c
./hello
Killed: 9
```
