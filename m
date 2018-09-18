From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Tue, 18 Sep 2018 09:48:01 +0000
Message-ID: <46779.c422329078@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422329078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46779&attempt_id=f8540a3b-d44e-4cd2-a92a-a01a0671d7ac)

Attempted: ibus-engines.typing-booster

Partial log (click to expand)
```
Wrapping program /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/libexec/ibus-setup-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/libexec  /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/bin
patching script interpreter paths in /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1
/nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1...
/nix/store/yhh7mcwss5kkbgadvz9f1iyf2h0j5gph-ibus-typing-booster-2.1.1
```
