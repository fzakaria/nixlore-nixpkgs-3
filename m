From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 3.5 -> 4.0
Date: Sat, 31 Mar 2018 12:00:00 +0000
Message-ID: <38208.c377688089@nixpkgs.nixlore.dev>
In-Reply-To: <38208@nixpkgs.nixlore.dev>
References: <38208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38208#issuecomment-377688089
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38208&attempt_id=251d6edc-0add-499b-bc1b-3df0b54224ba)

Attempted: libtins

Partial log (click to expand)
```
-- Installing: /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0/include/tins/sniffer.h
-- Installing: /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0/include/tins/tcp_stream.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0
shrinking /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0/lib/libtins.so.4.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0/lib
patching script interpreter paths in /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0
checking for references to /build in /nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0...
/nix/store/8qsi6ln7nhpfbcj7zrx7jcgsn8vc61vr-libtins-4.0
```
