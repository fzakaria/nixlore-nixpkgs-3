From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.44 -> 4.45
Date: Wed, 11 Apr 2018 08:56:23 +0000
Message-ID: <38741.c380379043@nixpkgs.nixlore.dev>
In-Reply-To: <38741@nixpkgs.nixlore.dev>
References: <38741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38741#issuecomment-380379043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38741&attempt_id=c0c13b5e-70e8-4687-b871-bfae080c9a04)

Attempted: di

Partial log (click to expand)
```
test -d /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/share/man/man1 || mkdir -p /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/share/man/man1
cp -f di.1 /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/share/man/man1/di.1
chmod 644 /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/share/man/man1/di.1
make[1]: Leaving directory '/private/tmp/nix-build-di-4.45.drv-0/di-4.45'
post-installation fixup
gzipping man pages under /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45/bin
patching script interpreter paths in /nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45
/nix/store/93j82ifb1pyrb8snnrhw1kk274m8iisw-di-4.45
```
