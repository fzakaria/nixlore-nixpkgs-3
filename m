From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 21:58:04 +0000
Message-ID: <46779.c422185506@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422185506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46779&attempt_id=4735b1d5-f6e3-4020-83f3-7ba570fa795f)

Attempted: ibus-engines.typing-booster

Partial log (click to expand)
```
Wrapping program /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/libexec/ibus-setup-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/libexec  /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/bin
patching script interpreter paths in /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1
/nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1...
/nix/store/9a9qx1lklax012fl3jqyvj396q4qnd32-ibus-typing-booster-2.1.1
```
