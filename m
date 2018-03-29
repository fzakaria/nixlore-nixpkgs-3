From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_bootstrap: 1.4-20161024 -> 1.4-20170531
Date: Thu, 29 Mar 2018 22:26:08 +0000
Message-ID: <38080.c377391345@nixpkgs.nixlore.dev>
In-Reply-To: <38080@nixpkgs.nixlore.dev>
References: <38080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38080#issuecomment-377391345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38080&attempt_id=10713951-823b-45ba-a54d-61c910da42d2)

Attempted: go_bootstrap

Partial log (click to expand)
```
---
Installed Go for darwin/amd64 in /nix/store/z72gf36g36ashy8vfk87piw65y7pa20c-go-1.4-bootstrap-20170531/share/go
Installed commands in /nix/store/z72gf36g36ashy8vfk87piw65y7pa20c-go-1.4-bootstrap-20170531/bin
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z72gf36g36ashy8vfk87piw65y7pa20c-go-1.4-bootstrap-20170531/bin
patching script interpreter paths in /nix/store/z72gf36g36ashy8vfk87piw65y7pa20c-go-1.4-bootstrap-20170531
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/z72gf36g36ashy8vfk87piw65y7pa20c-go-1.4-bootstrap-20170531
```
