From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.12 -> 2.13
Date: Tue, 25 Sep 2018 19:43:51 +0000
Message-ID: <47359.c424475880@nixpkgs.nixlore.dev>
In-Reply-To: <47359@nixpkgs.nixlore.dev>
References: <47359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47359#issuecomment-424475880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47359&attempt_id=e62bec48-4d3e-49fa-8c90-5912dae68b0f)

Attempted: newsboat

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/bin
patching script interpreter paths in /nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/contrib/getpocket.com/send-to-pocket.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/contrib/getpocket.com/create-pocket-user-token.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/contrib/bookmark-pinboard.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/contrib/bookmark-delicious.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13/contrib/bookmark-scuttle.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13...
/nix/store/dyg216ryzrrzp31f9zq2ahcrjrc2dkin-newsboat-2.13
```
