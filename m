From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] curl: 7.61.0 -> 7.62.0
Date: Fri, 16 Nov 2018 23:04:10 +0000
Message-ID: <50479.c439555571@nixpkgs.nixlore.dev>
In-Reply-To: <50479@nixpkgs.nixlore.dev>
References: <50479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50479#issuecomment-439555571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50479&attempt_id=c2b32b46-8150-478f-b430-f29a952a839a)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/k4rmbjx86cxs4g2f20wp3jhpyhbxghaf-curl-7.62.0-man
checking for references to /build in /nix/store/k4rmbjx86cxs4g2f20wp3jhpyhbxghaf-curl-7.62.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/ydgvlml8hf3f774qg3camjwj94mwi20w-curl-7.62.0-devdoc
gzipping man pages under /nix/store/ydgvlml8hf3f774qg3camjwj94mwi20w-curl-7.62.0-devdoc/share/man/
patching script interpreter paths in /nix/store/ydgvlml8hf3f774qg3camjwj94mwi20w-curl-7.62.0-devdoc
checking for references to /build in /nix/store/ydgvlml8hf3f774qg3camjwj94mwi20w-curl-7.62.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/a21rqn2cq3m7b3acdxh5fb61691n9xkq-curl-7.62.0-debug
patching script interpreter paths in /nix/store/a21rqn2cq3m7b3acdxh5fb61691n9xkq-curl-7.62.0-debug
checking for references to /build in /nix/store/a21rqn2cq3m7b3acdxh5fb61691n9xkq-curl-7.62.0-debug...
/nix/store/wk2sw9zlhxlfq4c8msggm91iw78lkdwx-curl-7.62.0-bin
```
