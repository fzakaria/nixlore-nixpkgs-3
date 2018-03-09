From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Fri, 09 Mar 2018 07:41:03 +0000
Message-ID: <36359.c371737275@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371737275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36359&attempt_id=cc31544a-4835-4eb2-8334-debfb37afb20)

Partial log (click to expand)
```
test_cpu_info_match_parser (tests.test_regex.TestRegexParser)
Test parsing /proc/cpuinfo without kwargs ... ok
test_normal (tests.test_format.TestFormatParser) ... ok

----------------------------------------------------------------------
Ran 17 tests in 0.006s

OK
cannot build derivation ‘/nix/store/s0zy03sjw77rvi4yhlfv18xxbzalklkx-papis-0.5.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/s0zy03sjw77rvi4yhlfv18xxbzalklkx-papis-0.5.3.drv’ failed
```
