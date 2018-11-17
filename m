From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glogg: init at 1.1.4
Date: Sat, 17 Nov 2018 20:20:25 +0000
Message-ID: <50520.c439644924@nixpkgs.nixlore.dev>
In-Reply-To: <50520@nixpkgs.nixlore.dev>
References: <50520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50520#issuecomment-439644924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50520&attempt_id=59b3cfeb-6b5a-4312-9744-fbff951e4aa7)

Attempted: glogg

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4
shrinking /nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4/bin/glogg
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4/bin
patching script interpreter paths in /nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4
checking for references to /build in /nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4...
postPatchMkspecs
/nix/store/jb5h05px91q6bhjc1y2ykryz46qq8zzm-glogg-1.1.4
```
