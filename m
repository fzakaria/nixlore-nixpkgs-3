From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.1 -> 0.12.2
Date: Fri, 11 May 2018 13:41:46 +0000
Message-ID: <40347.c388367029@nixpkgs.nixlore.dev>
In-Reply-To: <40347@nixpkgs.nixlore.dev>
References: <40347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40347#issuecomment-388367029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40347&attempt_id=a9d38762-d3b0-4612-8cd9-6d5a177ef2a1)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libfilezilla-0.12.2/tests'
make[1]: Leaving directory '/build/libfilezilla-0.12.2/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2
shrinking /nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2/lib/libfilezilla.so.0.0.0
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2/lib
patching script interpreter paths in /nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2
checking for references to /build in /nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2...
/nix/store/rf26p581gmnbbpnf8wa2mhnl7kdv2hwr-libfilezilla-0.12.2
```
