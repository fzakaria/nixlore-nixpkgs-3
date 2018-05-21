From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1 -> 9.12.1-P2
Date: Mon, 21 May 2018 04:13:19 +0000
Message-ID: <40867.c390548510@nixpkgs.nixlore.dev>
In-Reply-To: <40867@nixpkgs.nixlore.dev>
References: <40867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40867#issuecomment-390548510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40867&attempt_id=f9c23c41-fd14-448b-b609-9d0c359da9e1)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/0ra2j68gj7vxzhbcagy165mplzh3k8nn-bind-9.12.1-P2-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0ra2j68gj7vxzhbcagy165mplzh3k8nn-bind-9.12.1-P2-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vjdiz92zq70ddpghz9vhxc50fs3rjp2-bind-9.12.1-P2-dnsutils/bin
patching script interpreter paths in /nix/store/9vjdiz92zq70ddpghz9vhxc50fs3rjp2-bind-9.12.1-P2-dnsutils
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/36xki7zd76jxbwkw3r0smpbwa123k8pc-bind-9.12.1-P2-host/bin
patching script interpreter paths in /nix/store/36xki7zd76jxbwkw3r0smpbwa123k8pc-bind-9.12.1-P2-host
/nix/store/j9y9mxsd3n13girjb186kfxx9d8nwszm-bind-9.12.1-P2
```
