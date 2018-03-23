From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.16.3
Date: Fri, 23 Mar 2018 01:00:07 +0000
Message-ID: <37672.c375505563@nixpkgs.nixlore.dev>
In-Reply-To: <37672@nixpkgs.nixlore.dev>
References: <37672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37672#issuecomment-375505563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37672&attempt_id=1abfb83d-d37e-4316-a1ba-c041150757c5)

Attempted: gitMinimal, git, gitFull

Partial log (click to expand)
```
cannot build derivation '/nix/store/780whkmmp9j2m8xlphb4mjzlndvd8n3c-opensp-1.5.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cqbzcqx5x0frwds9hjc96pahiphdpvn0-serf-1.3.9.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/8hff3375q4kn1075nml0x097hfsmg2k8-docbook2X-0.8.8.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/crrqa8qslbdkqfl6mmgjzmls1x83jhp8-libXrender-0.9.10.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/i4bba2arv8sdrgc0zwi9zqh4frppj5k4-subversion-1.9.7.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/zjfafma32jwcy38pdhv3wwbkdys3qlwm-git-2.16.3.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/pk1bz0wnb3nzb7ckdc73rqy9k8jdayf0-libXft-2.3.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/01fsivh348jsgnl1mhscrq1p09fwjcnf-tk-8.6.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/m7wv9nqi4pqkxw1s0ym32knfdymlw521-git-2.16.3.drv': 36 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/05pcsflm9frsvijv81l72bil2bz5m29x-git-2.16.3.drv', '/nix/store/m7wv9nqi4pqkxw1s0ym32knfdymlw521-git-2.16.3.drv', '/nix/store/zjfafma32jwcy38pdhv3wwbkdys3qlwm-git-2.16.3.drv' failed
```
