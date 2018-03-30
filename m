From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confuse: 2.7 -> 3.2.1
Date: Fri, 30 Mar 2018 05:00:22 +0000
Message-ID: <38103.c377445549@nixpkgs.nixlore.dev>
In-Reply-To: <38103@nixpkgs.nixlore.dev>
References: <38103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38103#issuecomment-377445549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38103&attempt_id=41a4d485-d7bc-4bb1-bc73-81a28481c0a3)

Attempted: confuse

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 libconfuse.pc '/nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1/lib/pkgconfig'
make[2]: Leaving directory '/build/confuse-3.2.1'
make[1]: Leaving directory '/build/confuse-3.2.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1
shrinking /nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1/lib/libconfuse.so.2.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1/lib
patching script interpreter paths in /nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1
checking for references to /build in /nix/store/nbr6d47mgzxmmxymjh3rw0yc7il66wks-confuse-3.2.1...
```
