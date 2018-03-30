From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Fri, 30 Mar 2018 15:52:02 +0000
Message-ID: <37876.c377555050@nixpkgs.nixlore.dev>
In-Reply-To: <37876@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#issuecomment-377555050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37876&attempt_id=cf5d6f7a-1d14-48e9-b495-c3fb56cbc2d7)

Attempted: python2.pkgs.libais, python3.pkgs.libais

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17
shrinking /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17/lib/python3.6/site-packages/_ais.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17/lib  /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17/bin
patching script interpreter paths in /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17
checking for references to /tmp/nix-build-python3.6-libais-0.17.drv-0 in /nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17...
wrapping `/nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17/bin/aisdecode'...
wrapping `/nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17/bin/libais_stats'...
/nix/store/6f0baj1wac66ns2hjlnrxkfm6kpgsw60-python2.7-libais-0.17
/nix/store/55g0gw38qvdlf56p9phnpabwkwi7f2mp-python3.6-libais-0.17
```
