From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use stable tree
Date: Fri, 23 Mar 2018 11:01:40 +0000
Message-ID: <37692.c375623791@nixpkgs.nixlore.dev>
In-Reply-To: <37692@nixpkgs.nixlore.dev>
References: <37692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37692#issuecomment-375623791
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37692&attempt_id=e862be11-aaa0-4010-8f5c-d4c469901718)

Attempted: systemd

Partial log (click to expand)
```
cannot build derivation '/nix/store/qxx99llhk861rlwixaafpj870hsprrp8-python3-3.6.4-env.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/q7qnanmvj26nb6ff0kgjzb58q2c9pqf4-ronn-gems.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/h3yx6xw21a0jbm3fcxa48hjp50a3dmjh-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/nlhxh8gnvnxasqjvgm007a4c4hrz48fp-gnu-efi-3.0.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6xi6hzpmqkah2liqqmapa2cnsckfds4d-ronn-0.7.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/h4ak5daaf1v6x78mhmznrhh4m9xdswmr-util-linux-2.31.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2c2czlg5ffli2x8xvg6l4kh4bw1jajcr-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/jfd6zr91ck3sh4mmdb9gzwy2ihm67bbs-libidn2-2.0.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gdz46dk6vbjyajximhf58hwgkvi4f1rr-systemd-238.drv': 41 dependencies couldn't be built
error: build of '/nix/store/gdz46dk6vbjyajximhf58hwgkvi4f1rr-systemd-238.drv' failed
```
