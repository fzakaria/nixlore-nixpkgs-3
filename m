From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbitcointrader: 1.10.01 -> 1.40.13
Date: Sat, 31 Mar 2018 01:30:01 +0000
Message-ID: <38160.c377656286@nixpkgs.nixlore.dev>
In-Reply-To: <38160@nixpkgs.nixlore.dev>
References: <38160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38160#issuecomment-377656286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38160&attempt_id=8f77442d-4c59-4c58-b7d1-58bcc29e94a7)

Attempted: qtbitcointrader

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13
shrinking /nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13/bin/QtBitcoinTrader
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13/bin
patching script interpreter paths in /nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13
checking for references to /build in /nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13...
postPatchMkspecs
postPatchMkspecs
/nix/store/042dr3g6lq6vb3988q55wvs3wfhsqk48-qtbitcointrader-1.40.13
```
