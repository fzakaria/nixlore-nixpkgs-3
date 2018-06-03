From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.10.1 -> 0.10.2
Date: Sun, 03 Jun 2018 12:42:02 +0000
Message-ID: <41405.c394159791@nixpkgs.nixlore.dev>
In-Reply-To: <41405@nixpkgs.nixlore.dev>
References: <41405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41405#issuecomment-394159791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41405&attempt_id=96b19fe9-12bb-4cbe-80fe-532df348d30c)

Attempted: prosody

Partial log (click to expand)
```
shrinking /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/lib/prosody/util/hashes.so
shrinking /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/lib  /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/bin
patching script interpreter paths in /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2
/nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/mrf407dsbszxg9xmss9akrh21qkz2138-lua-5.2.3/bin/lua"
/nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/mrf407dsbszxg9xmss9akrh21qkz2138-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2...
/nix/store/ap4iybkdbikcar3ssvh84a6y97jmabvj-prosody-0.10.2
```
