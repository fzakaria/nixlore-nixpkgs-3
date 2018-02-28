From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 0.8.2 -> 0.8.3
Date: Wed, 28 Feb 2018 18:17:23 +0000
Message-ID: <36098.c369332117@nixpkgs.nixlore.dev>
In-Reply-To: <36098@nixpkgs.nixlore.dev>
References: <36098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36098#issuecomment-369332117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36098&attempt_id=03a031c4-93bb-42f8-8879-2eeea770e940)

Partial log (click to expand)
```
install -m 0644 yank.1 /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3
shrinking /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3/bin/yank
gzipping man pages under /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3/bin
patching script interpreter paths in /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3
checking for references to /build in /nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3...
/nix/store/i4amlvmcrzmxr3yw3p06sjw8aqy4npq6-yank-0.8.3
```
