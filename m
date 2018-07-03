From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.5 -> 2.0.6
Date: Tue, 03 Jul 2018 21:34:16 +0000
Message-ID: <42945.c402298557@nixpkgs.nixlore.dev>
In-Reply-To: <42945@nixpkgs.nixlore.dev>
References: <42945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42945#issuecomment-402298557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42945&attempt_id=ada8536b-f815-4f00-890f-5531dfe007a1)

Attempted: yaws

Partial log (click to expand)
```
shrinking /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/lib/yaws-2.0.6/priv/epam
shrinking /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/lib/yaws-2.0.6/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/lib/yaws-2.0.6/priv/lib/setuid_drv.so
gzipping man pages under /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/lib  /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/bin
patching script interpreter paths in /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6
/nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6...
/nix/store/46dqyp2lkjq1x2cp7j3amdabzy6skpkx-yaws-2.0.6
```
