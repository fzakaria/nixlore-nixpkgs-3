From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: 1.8.0 -> 1.10.0
Date: Sat, 20 Oct 2018 20:04:57 +0000
Message-ID: <48759.c431613909@nixpkgs.nixlore.dev>
In-Reply-To: <48759@nixpkgs.nixlore.dev>
References: <48759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48759#issuecomment-431613909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48759&attempt_id=af301399-64f2-46d2-bb55-43e029a72e14)

Attempted: stern

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin
shrinking /nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin/bin/stern
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin/bin
patching script interpreter paths in /nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin
checking for references to /build in /nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/sncfph3dmjv2k01hav1h610sdijrnn6a-stern-1.10.0-bin
```
