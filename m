From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletml: fix build failure due to -Wformat-security
Date: Sat, 02 Jun 2018 08:40:31 +0000
Message-ID: <41387.c394070513@nixpkgs.nixlore.dev>
In-Reply-To: <41387@nixpkgs.nixlore.dev>
References: <41387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41387#issuecomment-394070513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41387&attempt_id=767edd7e-12b7-421a-904a-62c06aa4366b)

Attempted: bulletml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6
shrinking /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6/lib/libbulletml.so
shrinking /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6/lib/libbulletml.so.0d2
shrinking /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6/lib/libbulletml.so.0d2.0
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6/lib
patching script interpreter paths in /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6
checking for references to /build in /nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6...
/nix/store/yhggv6plpayrkggh2nginjgsdmcnhs6l-bulletml-0.0.6
```
