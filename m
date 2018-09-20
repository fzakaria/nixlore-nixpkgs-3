From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opusfile: 0.10 -> 0.11
Date: Thu, 20 Sep 2018 13:59:44 +0000
Message-ID: <46981.c423194001@nixpkgs.nixlore.dev>
In-Reply-To: <46981@nixpkgs.nixlore.dev>
References: <46981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46981#issuecomment-423194001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46981&attempt_id=c9b03c3d-9877-477a-a609-6af668baf6f4)

Attempted: opusfile

Partial log (click to expand)
```
make[1]: Leaving directory '/build/opusfile-0.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11
shrinking /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11/lib/libopusurl.so.0.4.4
shrinking /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11/lib/libopusfile.so.0.4.4
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11/lib
patching script interpreter paths in /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11
checking for references to /build in /nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11...
/nix/store/3pdlsz5a13sv0aphbch9k70cwz2b8zib-opusfile-0.11
```
