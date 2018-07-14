From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 19:09:14 +0000
Message-ID: <43430.c405043643@nixpkgs.nixlore.dev>
In-Reply-To: <43430@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#issuecomment-405043643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43430&attempt_id=c02e2ebc-d142-41ea-8370-024496d309c0)

Attempted: rebar3, hex2nix

Partial log (click to expand)
```
mkdir -p ""/nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7/bin""
cp "/build/source/_build/default/bin/hex2nix" ""/nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7/bin""
chmod a+x ""/nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7/bin"/hex2nix"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7
patching script interpreter paths in /nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7
/nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7/bin/hex2nix: interpreter directive changed from "/usr/bin/env escript" to "/nix/store/7617y3r3zkwrsjq587gsh4bv0mq4q3rb-erlang-19.3.6.6/bin/escript"
checking for references to /build in /nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7...
/nix/store/dwwh0w2gildd9cwjfwqrk9ql8rf381p3-rebar3-3.6.1
/nix/store/zlrxsw40pv48r2ac77g4imrc169g6k15-hex2nix-0.0.6-a31eadd7
```
