From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tikzit: init at 2.0
Date: Thu, 25 Oct 2018 15:44:21 +0000
Message-ID: <48479.c433102692@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479#issuecomment-433102692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48479&attempt_id=c69391de-9021-4abe-8ba7-9391d43bebbf)

Attempted: tikzit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0
shrinking /nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0/bin/tikzit
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0/bin
patching script interpreter paths in /nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0
checking for references to /build in /nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/vyaq1x6kgkz5ksgw0dqjaayxh4qbld82-tikzit-2.0
```
