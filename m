From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 0.8.2 -> 0.8.3
Date: Wed, 28 Feb 2018 05:21:31 +0000
Message-ID: <36098.c369125162@nixpkgs.nixlore.dev>
In-Reply-To: <36098@nixpkgs.nixlore.dev>
References: <36098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36098#issuecomment-369125162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36098&attempt_id=1e39b5de-7567-40ea-b1fc-9caf0fa2abcf)

Partial log (click to expand)
```
install -m 0644 yank.1 /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3
shrinking /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3/bin/yank
gzipping man pages under /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3/bin 
patching script interpreter paths in /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3
checking for references to /tmp/nix-build-yank-0.8.3.drv-0 in /nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3...
/nix/store/bzk4wbsksyjga0f8nccwrbangv2416vz-yank-0.8.3
```
