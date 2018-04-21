From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Sat, 21 Apr 2018 21:04:08 +0000
Message-ID: <25655.c383330672@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-383330672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.25655&attempt_id=f3ee3491-1fc5-478b-b28a-53ccd4ea3a47)

Attempted: beam.packages.erlang.airbrakify

Partial log (click to expand)
```

Unsafe variable found at:
  lib/httpoison.ex:66

Generated httpoison app
installing
post-installation fixup
patching script interpreter paths in /nix/store/jv4lb2i4rrpsair2swr227xcf7xh3dcx-httpoison-0.8.3
cannot build derivation '/nix/store/r4vs9i6m0f905wwma8xhxvn5cx5f1mmg-airbrakify-0.0.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r4vs9i6m0f905wwma8xhxvn5cx5f1mmg-airbrakify-0.0.1.drv' failed
```
