From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 6.1.4 -> 6.4.2
Date: Mon, 10 Sep 2018 11:12:27 +0000
Message-ID: <46474.c419877172@nixpkgs.nixlore.dev>
In-Reply-To: <46474@nixpkgs.nixlore.dev>
References: <46474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46474#issuecomment-419877172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46474&attempt_id=f3ddef66-318d-4476-9e7f-d76d3d2be5f0)

Attempted: datadog-agent

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/dogstatsd
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/.agent-wrapped
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/py-launcher
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/lib  /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin
patching script interpreter paths in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
checking for references to /build in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
```
