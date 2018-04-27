From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 22:14:48 +0000
Message-ID: <39624.c385107705@nixpkgs.nixlore.dev>
In-Reply-To: <39624@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#issuecomment-385107705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39624&attempt_id=e758bcc0-f993-4026-9415-e1c66b32cede)

Attempted: kcov

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35
shrinking /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35/bin/kcov
shrinking /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35/bin/kcov-system-daemon
gzipping man pages under /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35/bin
patching script interpreter paths in /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35
checking for references to /build in /nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35...
/nix/store/7rcfrlhx5pnq2z9jd5x5wb09mxnh2f7q-kcov-35
```
