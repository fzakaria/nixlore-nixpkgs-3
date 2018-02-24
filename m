From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: 1.9.1 -> 1.9.4
Date: Sat, 24 Feb 2018 19:02:51 +0000
Message-ID: <35483.c368251337@nixpkgs.nixlore.dev>
In-Reply-To: <35483@nixpkgs.nixlore.dev>
References: <35483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35483#issuecomment-368251337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35483&attempt_id=f394281d-e78d-4d3c-b8f5-d2e69caaa413)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4
shrinking /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4/bin/cudf2lp
shrinking /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4/bin/aspcud
gzipping man pages under /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4/bin 
patching script interpreter paths in /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4
checking for references to /tmp/nix-build-aspcud-1.9.4.drv-0 in /nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4...
/nix/store/1icd4cdsdry8cgjqm7xl220bjy30p6mq-aspcud-1.9.4
```
