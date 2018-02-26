From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daemonize: 1.7.7 -> 1.7.8
Date: Mon, 26 Feb 2018 05:42:04 +0000
Message-ID: <35607.c368395993@nixpkgs.nixlore.dev>
In-Reply-To: <35607@nixpkgs.nixlore.dev>
References: <35607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35607#issuecomment-368395993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35607&attempt_id=6ebab040-34bd-4e2b-8e7d-118642224264)

Partial log (click to expand)
```
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0755 daemonize /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/sbin
mkdir -p /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/share/man/man1
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 ./daemonize.1 /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/sbin
patching script interpreter paths in /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8
moving /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/sbin/* to /nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8/bin
/nix/store/n7503xcx53w09jcyjihxmwq6vccnb4w7-daemonize-1.7.8
```
