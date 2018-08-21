From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.6.2 -> 4.7
Date: Tue, 21 Aug 2018 22:49:33 +0000
Message-ID: <45186.c414846391@nixpkgs.nixlore.dev>
In-Reply-To: <45186@nixpkgs.nixlore.dev>
References: <45186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45186#issuecomment-414846391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45186&attempt_id=08e92d3e-5ddb-41d4-a246-5d843a2068ec)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/share/man/
/nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip is /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip
stripping (with command /nix/store/3bq0zgzfmfynpkwxs0f6r5xrasi987ps-binutils-2.30/bin/strip and flags -S) in /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/lib  /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/bin
patching script interpreter paths in /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7
/nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/kzw8raiczl5py6q1npm25ygrpmgynbq6-python-2.7.15/bin/python"
checking for references to /build in /nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7...
wrapping `/nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7/bin/.hg-wrapped'...
/nix/store/j41h6dyqwrs3zm7zhr06wyqpmc0s0r0l-mercurial-4.7
```
