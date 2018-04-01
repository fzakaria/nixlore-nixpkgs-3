From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sun, 01 Apr 2018 15:15:45 +0000
Message-ID: <38233.c377793610@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377793610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=138ed5ac-6e89-4e93-88c3-8522355589ea)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4ipa16id665l3l6ws3ry2x81fyvvn961-kubernetes-1.9.1-man
checking for references to /build in /nix/store/4ipa16id665l3l6ws3ry2x81fyvvn961-kubernetes-1.9.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/avswr6fgr1cbfqdf6pg1yi7xn4aw0i2z-kubernetes-1.9.1-pause
shrinking /nix/store/avswr6fgr1cbfqdf6pg1yi7xn4aw0i2z-kubernetes-1.9.1-pause/bin/pause
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/avswr6fgr1cbfqdf6pg1yi7xn4aw0i2z-kubernetes-1.9.1-pause/bin
patching script interpreter paths in /nix/store/avswr6fgr1cbfqdf6pg1yi7xn4aw0i2z-kubernetes-1.9.1-pause
checking for references to /build in /nix/store/avswr6fgr1cbfqdf6pg1yi7xn4aw0i2z-kubernetes-1.9.1-pause...
/nix/store/iiyhx0gfal70mgia0db2jdk0acl7vdzx-kubernetes-1.9.1
```
