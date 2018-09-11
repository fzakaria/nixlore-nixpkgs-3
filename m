From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 6.1.4 -> 6.4.2
Date: Tue, 11 Sep 2018 08:39:45 +0000
Message-ID: <46474.c420194805@nixpkgs.nixlore.dev>
In-Reply-To: <46474@nixpkgs.nixlore.dev>
References: <46474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46474#issuecomment-420194805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46474&attempt_id=c78e04c0-6514-4c9e-90c6-0a952ddbd901)

Attempted: datadog-agent

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/py-launcher
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/dogstatsd
shrinking /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin/.agent-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/lib  /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin/bin
patching script interpreter paths in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
checking for references to /build in /nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/393bhgyyvqkqz0hkanqyyfd7zqqxil4y-datadog-agent-6.4.2-bin
```
