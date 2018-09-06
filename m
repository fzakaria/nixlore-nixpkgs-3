From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.2
Date: Thu, 06 Sep 2018 23:47:09 +0000
Message-ID: <46233.c419276497@nixpkgs.nixlore.dev>
In-Reply-To: <46233@nixpkgs.nixlore.dev>
References: <46233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46233#issuecomment-419276497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46233&attempt_id=931e89ff-8aeb-460e-8640-e608c34c8cef)

Attempted: log4cplus

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/0czr8567vsxgrsnkc7fv3hl29vid1rk3-log4cplus-2.0.2/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 log4cplus.pc '/nix/store/0czr8567vsxgrsnkc7fv3hl29vid1rk3-log4cplus-2.0.2/lib/pkgconfig'
make[3]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.2.drv-0/log4cplus-2.0.2'
make[2]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.2.drv-0/log4cplus-2.0.2'
make[1]: Leaving directory '/private/tmp/nix-build-log4cplus-2.0.2.drv-0/log4cplus-2.0.2'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0czr8567vsxgrsnkc7fv3hl29vid1rk3-log4cplus-2.0.2/lib
patching script interpreter paths in /nix/store/0czr8567vsxgrsnkc7fv3hl29vid1rk3-log4cplus-2.0.2
/nix/store/0czr8567vsxgrsnkc7fv3hl29vid1rk3-log4cplus-2.0.2
```
