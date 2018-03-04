From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 14:33:08 +0000
Message-ID: <36108.c370233691@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370233691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=bef9528f-7ce6-41e2-948f-cf45a77b5e41)

Partial log (click to expand)
```
running build_ext
make: 'libminiupnpc.a' is up to date.
copying build/lib.linux-aarch64-2.7/miniupnpc.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/n69ks4gzqa1dpdgi342ii5qcc9ky0x6i-python2.7-miniupnpc-2.0.2
/nix/store/kak4aq39myy2qwnwywk906cl5il77mfa-python3.6-miniupnpc-2.0.2
```
