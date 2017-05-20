From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Sat, 20 May 2017 11:30:25 +0000
Message-ID: <25921.c302867510@nixpkgs.nixlore.dev>
In-Reply-To: <25921@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#issuecomment-302867510
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something in the stdenv is trying to refer to the man output 😕, also not sure why that breaks the build.
```
output ‘/nix/store/vrkx52xhl4y54dnvq169g8va5m74786j-stdenv-darwin’ is not allowed to refer to path ‘/nix/store/pmwxqq97xx865pxq64jdgcphfpdzf7gc-clang-4.0.0-man’
```
