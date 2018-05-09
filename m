From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.1.9 -> 4.4.1
Date: Wed, 09 May 2018 19:05:37 +0000
Message-ID: <40237.c387843253@nixpkgs.nixlore.dev>
In-Reply-To: <40237@nixpkgs.nixlore.dev>
References: <40237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40237#issuecomment-387843253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40237&attempt_id=3a3503c4-fd1a-4e19-8074-6b28c0a3a0fb)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/libexec/beid-changepin
shrinking /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/libexec/beid-askpin
shrinking /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/lib/libeidviewer.so.0.1.0
shrinking /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/lib  /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/libexec  /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/bin
patching script interpreter paths in /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1
/nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1...
/nix/store/ng74cr7r04a6p4fx3fmw9r3c2mbkv9yz-eid-mw-4.4.1
```
