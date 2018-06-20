From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Wed, 20 Jun 2018 19:19:12 +0000
Message-ID: <42150.c398865813@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-398865813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=17ceab0b-7b29-4645-af38-7e9b6c5261ff)

Attempted: libgcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/knyrrfcdfknrwshzp05cannibq8lx3h4-libgcrypt-1.8.3/lib
patching script interpreter paths in /nix/store/knyrrfcdfknrwshzp05cannibq8lx3h4-libgcrypt-1.8.3
gzipping man pages under /nix/store/k96080m4yf9gz4n2ywwhhc6nsj4srb2r-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k96080m4yf9gz4n2ywwhhc6nsj4srb2r-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/k96080m4yf9gz4n2ywwhhc6nsj4srb2r-libgcrypt-1.8.3-dev
/nix/store/k96080m4yf9gz4n2ywwhhc6nsj4srb2r-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0igbvk5s4kvimsy7qs3hkic3fr6acvg3-libgcrypt-1.8.3-info
/nix/store/knyrrfcdfknrwshzp05cannibq8lx3h4-libgcrypt-1.8.3
```
