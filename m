From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstl: init at 0.9.3
Date: Thu, 19 Apr 2018 17:00:39 +0000
Message-ID: <38970.c382808651@nixpkgs.nixlore.dev>
In-Reply-To: <38970@nixpkgs.nixlore.dev>
References: <38970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38970#issuecomment-382808651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38970&attempt_id=a729fa0a-349c-43d2-af60-4461d895f20a)

Attempted: fstl

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3
shrinking /nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3/bin/fstl
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3/bin
patching script interpreter paths in /nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3
checking for references to /build in /nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3...
postPatchMkspecs
/nix/store/kh5p49kk2npaddixgrmv09877dh5rf0k-fstl-0.9.3
```
