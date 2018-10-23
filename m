From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-prompt: init at 1.0.4
Date: Tue, 23 Oct 2018 07:08:54 +0000
Message-ID: <48614.c432121868@nixpkgs.nixlore.dev>
In-Reply-To: <48614@nixpkgs.nixlore.dev>
References: <48614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48614#issuecomment-432121868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48614&attempt_id=a0a1aa0a-1a13-4a33-8b28-4a2cd09a0573)

Attempted: kube-prompt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin
shrinking /nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin/bin/kube-prompt
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin/bin
patching script interpreter paths in /nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin
checking for references to /build in /nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/sfcfjgr654g01h9r7yyff28i23fs2h0p-kube-prompt-1.0.4-bin
```
