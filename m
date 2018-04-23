From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rankwidth: init at 0.7
Date: Mon, 23 Apr 2018 23:00:28 +0000
Message-ID: <38802.c383749333@nixpkgs.nixlore.dev>
In-Reply-To: <38802@nixpkgs.nixlore.dev>
References: <38802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38802#issuecomment-383749333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38802&attempt_id=696e18de-e8e3-460e-95da-a75465c5d497)

Attempted: rankwidth

Partial log (click to expand)
```
 /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c -m 644 rw.h '/nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7/include'
make[1]: Leaving directory '/build/rw-0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7
shrinking /nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7/lib/librw.so.0.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7/lib
patching script interpreter paths in /nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7
checking for references to /build in /nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7...
/nix/store/fnfmx18v30fq1izahadyggry755ag9nl-rankwidth-0.7
```
