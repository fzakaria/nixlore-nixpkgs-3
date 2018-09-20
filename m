From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.37.0 -> 8.38.0
Date: Thu, 20 Sep 2018 12:49:44 +0000
Message-ID: <46968.c423170834@nixpkgs.nixlore.dev>
In-Reply-To: <46968@nixpkgs.nixlore.dev>
References: <46968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46968#issuecomment-423170834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46968&attempt_id=da24b076-5aa4-4fe3-af4b-49c110987e54)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/lib/rsyslog/lmnet.so
shrinking /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/lib/rsyslog/lmzlibw.so
shrinking /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/lib/rsyslog/lmregexp.so
gzipping man pages under /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/lib  /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/bin  /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/sbin
patching script interpreter paths in /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0
checking for references to /build in /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0...
moving /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/sbin/* to /nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0/bin
/nix/store/54wrc6zahryix5hfl3dlrzqnxw4rhxyz-rsyslog-8.38.0
```
