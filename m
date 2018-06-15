From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elisa: 0.1 -> 0.1.80
Date: Fri, 15 Jun 2018 19:02:04 +0000
Message-ID: <42062.c397714153@nixpkgs.nixlore.dev>
In-Reply-To: <42062@nixpkgs.nixlore.dev>
References: <42062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42062#issuecomment-397714153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42062&attempt_id=16ddb6a1-e737-42e1-9118-23ef9dd00765)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80/bin/.elisa-wrapped
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80/lib  /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80/bin
patching script interpreter paths in /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80
checking for references to /build in /nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80...
postPatchMkspecs
postPatchMkspecs
/nix/store/4clprpv13c488s3j2yix79ghl0pn7vd5-elisa-0.1.80
```
