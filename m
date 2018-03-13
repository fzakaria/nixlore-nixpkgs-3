From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Tue, 13 Mar 2018 22:42:19 +0000
Message-ID: <36940.c372843664@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-372843664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36940&attempt_id=bcbf8063-3519-4d63-ba62-bd2ac9505c05)

Attempted: libgksu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12
shrinking /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/bin/.gksu-properties-wrapped
/nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12
shrinking /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/lib/libgksu2.so.0.0.2
shrinking /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/lib/libgksu/gksu-run-helper
gzipping man pages under /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/lib  /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12/bin
patching script interpreter paths in /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12
checking for references to /build in /nix/store/a56drqak2l9z62s7dxkyjcg3b14pv7zb-libgksu-2.0.12...
```
