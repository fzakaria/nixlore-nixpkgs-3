From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Wed, 11 Jul 2018 18:56:04 +0000
Message-ID: <41908.c404274872@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-404274872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=7e7aa888-5118-4496-8aa4-9631e88a764f)

Attempted: skopeo

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/spriwza2cv8jc6q35pk2skxz36asnwdd-skopeo-0.1.30-bin/bin
patching script interpreter paths in /nix/store/spriwza2cv8jc6q35pk2skxz36asnwdd-skopeo-0.1.30-bin
checking for references to /build in /nix/store/spriwza2cv8jc6q35pk2skxz36asnwdd-skopeo-0.1.30-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/wbqmblm5sahvdhyjjcrgdrfcj04cf7rj-skopeo-0.1.30-man
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wbqmblm5sahvdhyjjcrgdrfcj04cf7rj-skopeo-0.1.30-man
checking for references to /build in /nix/store/wbqmblm5sahvdhyjjcrgdrfcj04cf7rj-skopeo-0.1.30-man...
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
/nix/store/spriwza2cv8jc6q35pk2skxz36asnwdd-skopeo-0.1.30-bin
```
