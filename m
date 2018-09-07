From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.19 -> 4.20
Date: Fri, 07 Sep 2018 09:55:17 +0000
Message-ID: <46227.c419388037@nixpkgs.nixlore.dev>
In-Reply-To: <46227@nixpkgs.nixlore.dev>
References: <46227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46227#issuecomment-419388037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46227&attempt_id=445abc22-3009-4baf-a60d-94ffcdfd69fd)

Attempted: nspr

Partial log (click to expand)
```
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/py1hapjrgv0dqwjgpkcz94cna1w9xprj-nspr-4.20/lib
patching script interpreter paths in /nix/store/py1hapjrgv0dqwjgpkcz94cna1w9xprj-nspr-4.20
checking for references to /build in /nix/store/py1hapjrgv0dqwjgpkcz94cna1w9xprj-nspr-4.20...
shrinking RPATHs of ELF executables and libraries in /nix/store/f675qnic6hmalya8rlg82bl9v4aszvj3-nspr-4.20-dev
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f675qnic6hmalya8rlg82bl9v4aszvj3-nspr-4.20-dev/lib  /nix/store/f675qnic6hmalya8rlg82bl9v4aszvj3-nspr-4.20-dev/bin
patching script interpreter paths in /nix/store/f675qnic6hmalya8rlg82bl9v4aszvj3-nspr-4.20-dev
checking for references to /build in /nix/store/f675qnic6hmalya8rlg82bl9v4aszvj3-nspr-4.20-dev...
/nix/store/py1hapjrgv0dqwjgpkcz94cna1w9xprj-nspr-4.20
```
