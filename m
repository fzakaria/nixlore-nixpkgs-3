From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: 7.1 -> 7.2
Date: Sat, 10 Nov 2018 02:17:09 +0000
Message-ID: <50103.c437550527@nixpkgs.nixlore.dev>
In-Reply-To: <50103@nixpkgs.nixlore.dev>
References: <50103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50103#issuecomment-437550527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50103&attempt_id=ea1ce6f6-2cc4-407d-b994-422023b586c2)

Attempted: gradio

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2
shrinking /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2/bin/gradio
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2/bin
patching script interpreter paths in /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2
checking for references to /build in /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2...
Wrapping program /nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2/bin/gradio
/nix/store/frihm0v5zyn05sr2wwh6wxgp1f0pszws-gradio-7.2
```
