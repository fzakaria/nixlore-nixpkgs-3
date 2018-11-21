From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsv: Add darwin.Security as dependency on MacOS
Date: Wed, 21 Nov 2018 20:13:02 +0000
Message-ID: <50836.c440795413@nixpkgs.nixlore.dev>
In-Reply-To: <50836@nixpkgs.nixlore.dev>
References: <50836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50836#issuecomment-440795413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50836&attempt_id=a666f937-d6e4-4133-9fd1-95de36eb260a)

Attempted: xsv

Partial log (click to expand)
```
test test_table::table ... ok

test result: ok. 422 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kwamm9f9lw5j4mg1ma3nk4q5804ns65n-xsv-0.13.0/bin
patching script interpreter paths in /nix/store/kwamm9f9lw5j4mg1ma3nk4q5804ns65n-xsv-0.13.0
/nix/store/kwamm9f9lw5j4mg1ma3nk4q5804ns65n-xsv-0.13.0
```
