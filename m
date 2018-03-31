From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.5 -> 1.7.6
Date: Sat, 31 Mar 2018 15:04:22 +0000
Message-ID: <38224.c377699267@nixpkgs.nixlore.dev>
In-Reply-To: <38224@nixpkgs.nixlore.dev>
References: <38224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38224#issuecomment-377699267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38224&attempt_id=41bb5436-6f91-4ef9-8b03-e9fe9e508b50)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
cannot build derivation '/nix/store/q9js7rk2yjryp08ni17h9xgskzljycnw-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sdff5fzlz42nfikacia21xziqk1mifb3-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/n35gwc3wrdhxh3whk5cmvggm9rk9vcsx-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/grvi8pypvgba2b0silx6nlv5m0lddnl3-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/98lnkfrm8gsvj2cr279rijf0ai8l9y05-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jxvgqy39anql3sq2z8g08cmmxsf71vk9-graphite2-1.3.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/93b7wf4kb8wp82hf1kkcb3wbpgab2mvr-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/jzh8094cxr9iil41nzr3m89cr90xj37y-harfbuzz-1.7.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qdxzvinv7b3psasjy3q53c11id15rpn1-harfbuzz-icu-1.7.6.drv': 11 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qdxzvinv7b3psasjy3q53c11id15rpn1-harfbuzz-icu-1.7.6.drv' failed
```
