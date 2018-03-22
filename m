From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: build with gcc6
Date: Thu, 22 Mar 2018 20:50:31 +0000
Message-ID: <37653.c375453064@nixpkgs.nixlore.dev>
In-Reply-To: <37653@nixpkgs.nixlore.dev>
References: <37653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37653#issuecomment-375453064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37653&attempt_id=f3f36d0f-2b86-42ef-b2d8-1baf423a6c57)

Attempted: kmsxx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10
shrinking /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/lib  /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10
checking for references to /build in /nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10...
/nix/store/8rfmf8igz9pcj3xpyiy8ri1if0sglq07-kmsxx-2017-10-10
```
