From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password: 0.10.0 -> 1.0.0
Date: Thu, 04 Jun 2020 07:07:19 +0000
Message-ID: <88933.c638648656@nixpkgs.nixlore.dev>
In-Reply-To: <88933@nixpkgs.nixlore.dev>
References: <88933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88933#issuecomment-638648656
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/lass/.cache/nixpkgs-review/pr-88933/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/rpbb5nc1z9q4csicdjd827am1j2vgbvg-source':
  wanted: sha256:00w1ywjg4bmh2dw3099fwswjr29zwfx2sjgqa8djfiaji49gwxcf
  got:    sha256:0pscm61dc69vmkrzrnxi531d37ig9y48w8q1lvzsg13zvvwaw8hs
cannot build derivation '/nix/store/nhqsxs98m2fxk0lfg4v32yb92hxdbl4j-1password-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fsf5rwnyg4df0afsbrnp01iyafkwbs9v-env.drv': 1 dependencies couldn't be built
```
