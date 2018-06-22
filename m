From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Fri, 22 Jun 2018 15:48:54 +0000
Message-ID: <42371.c399488060@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-399488060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=eb385424-a1aa-4227-b285-7f2ef28b46cb)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/cpr7gk7j3282lyvrkyirg5jscabimifz-hook.drv
building '/nix/store/cpr7gk7j3282lyvrkyirg5jscabimifz-hook.drv'...
/nix/store/cl03pc511w33wmrjaj08da5r7v532s2n-hook
/nix/store/9vax8m1g8p085phynq8a2yl3nc7h74pq-cntr-1.2.0
```
