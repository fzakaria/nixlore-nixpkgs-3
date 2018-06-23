From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig-proxy: 2.6.2 -> 2.6.3
Date: Sat, 23 Jun 2018 17:38:39 +0000
Message-ID: <42441.c399696021@nixpkgs.nixlore.dev>
In-Reply-To: <42441@nixpkgs.nixlore.dev>
References: <42441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42441#issuecomment-399696021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42441&attempt_id=b953602a-2622-491c-8a4b-92c20240b522)

Attempted: xmrig-proxy

Partial log (click to expand)
```
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash: fork: retry: Resource temporarily unavailable
/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash: fork: Resource temporarily unavailable
make[2]: *** [Makefile:415: all-recursive] Error 254
make[2]: Leaving directory '/private/tmp/nix-build-libmicrohttpd-0.9.59.drv-0/libmicrohttpd-0.9.59/src'
make[1]: *** [Makefile:546: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libmicrohttpd-0.9.59.drv-0/libmicrohttpd-0.9.59'
make: *** [Makefile:451: all] Error 2
builder for '/nix/store/zhxivwz1sys7r3y40nywhsmi8wjdy139-libmicrohttpd-0.9.59.drv' failed with exit code 2
cannot build derivation '/nix/store/fng5v4iq59ad8dlx7brwvdq6d26s163j-xmrig-proxy-2.6.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fng5v4iq59ad8dlx7brwvdq6d26s163j-xmrig-proxy-2.6.3.drv' failed
```
