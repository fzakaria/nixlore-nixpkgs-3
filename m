From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libite: 2.0.1 -> 2.0.2
Date: Mon, 14 May 2018 09:17:17 +0000
Message-ID: <40484.c388751295@nixpkgs.nixlore.dev>
In-Reply-To: <40484@nixpkgs.nixlore.dev>
References: <40484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40484#issuecomment-388751295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40484&attempt_id=cbfe757e-d6a2-453d-9d8a-83d4f855587e)

Attempted: libite

Partial log (click to expand)
```
        futimens(out, tv);
        ^
2 warnings and 2 errors generated.
make[2]: *** [Makefile:510: libite_la-copyfile.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-libite-2.0.2.drv-0/source/src'
make[1]: *** [Makefile:473: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libite-2.0.2.drv-0/source'
make: *** [Makefile:361: all] Error 2
builder for '/nix/store/8pn7k8zv9pjsq4qzgxk7ybmcj307gw3i-libite-2.0.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8pn7k8zv9pjsq4qzgxk7ybmcj307gw3i-libite-2.0.2.drv' failed
```
