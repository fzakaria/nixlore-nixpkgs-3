From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] squid: fix CVE-2018-1000024 & CVE-2018-1000027
Date: Sun, 04 Feb 2018 09:31:56 +0000
Message-ID: <34582.c362893565@nixpkgs.nixlore.dev>
In-Reply-To: <34582@nixpkgs.nixlore.dev>
References: <34582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34582#issuecomment-362893565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34582&attempt_id=1058863b-5279-4350-b931-af638ba64a99)

Partial log (click to expand)
```
cc1plus: warning: unrecognized command line option '-Wno-deprecated-register'
make[3]: *** [Makefile:863: Libxml2Parser.lo] Error 1
make[3]: Leaving directory '/build/squid-4.0.23/src/esi'
make[2]: *** [Makefile:6942: all-recursive] Error 1
make[2]: Leaving directory '/build/squid-4.0.23/src'
make[1]: *** [Makefile:5961: all] Error 2
make[1]: Leaving directory '/build/squid-4.0.23/src'
make: *** [Makefile:582: all-recursive] Error 1
builder for '/nix/store/m1sp4n1xh624x7b45ag0yw8pj5yflrsm-squid-4.0.23.drv' failed with exit code 2
error: build of '/nix/store/kjyrj0fjrrs603kccka4xa75hg212srv-squid-3.5.27.drv', '/nix/store/m1sp4n1xh624x7b45ag0yw8pj5yflrsm-squid-4.0.23.drv' failed
```
