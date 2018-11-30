From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 60.3.0 -> 60.3.2
Date: Fri, 30 Nov 2018 16:03:50 +0000
Message-ID: <51280.c443250801@nixpkgs.nixlore.dev>
In-Reply-To: <51280@nixpkgs.nixlore.dev>
References: <51280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51280#issuecomment-443250801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51280&attempt_id=eef54d46-24bf-49fc-a9ec-54673f51c9ac)

Attempted: thunderbird

The following builds were skipped because they don't evaluate on aarch64-linux: thunderbird-bin

Partial log (click to expand)
```
shrinking /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2/lib/thunderbird/libldif60.so
shrinking /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2/lib/thunderbird/libprldap60.so
shrinking /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2/lib/thunderbird/pingsender
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2/lib  /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2/bin
patching script interpreter paths in /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2
checking for references to /build in /nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2...
running install tests
 Thunderbird 60.3.2
/nix/store/jnnzsrkvkqpag8nvnprq4jx955c8y0hw-thunderbird-60.3.2
```
