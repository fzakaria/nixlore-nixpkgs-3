From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Show bash backtrace on error
Date: Sun, 19 Jun 2016 23:41:53 +0000
Message-ID: <16315.c227027528@nixpkgs.nixlore.dev>
In-Reply-To: <16315@nixpkgs.nixlore.dev>
References: <16315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16315#issuecomment-227027528
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting closer to something useful. Now I'm able to show some of the backtrace but it's not there yet. Maybe it could be activated only on `--trace` or something.

```
---------[ backtrace ]---------
/nix/store/998ccxd13020l4sicm8j40nksi99ky6c-stdenv-linux-boot/setup:736 configurePhase()
/nix/store/998ccxd13020l4sicm8j40nksi99ky6c-stdenv-linux-boot/setup:899 evalPhase()
/nix/store/998ccxd13020l4sicm8j40nksi99ky6c-stdenv-linux-boot/setup:932 genericBuild()
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh:2 main()
-------------------------------

```
