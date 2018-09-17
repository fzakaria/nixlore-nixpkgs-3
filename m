From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Mon, 17 Sep 2018 21:58:31 +0000
Message-ID: <46779.c422185635@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422185635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46779&attempt_id=a47408d1-d922-40b3-aa1f-18d0a27a61b5)

Attempted: ibus-engines.typing-booster

Partial log (click to expand)
```
Wrapping program /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/libexec/ibus-engine-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/libexec  /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/bin
patching script interpreter paths in /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1
/nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1...
/nix/store/xvzhyrc838r99270p9r9lzv2s9a9vcxm-ibus-typing-booster-2.1.1
```
