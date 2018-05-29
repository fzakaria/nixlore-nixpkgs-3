From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtlocation: enable parallel building
Date: Tue, 29 May 2018 13:42:03 +0000
Message-ID: <41205.c392780886@nixpkgs.nixlore.dev>
In-Reply-To: <41205@nixpkgs.nixlore.dev>
References: <41205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41205#issuecomment-392780886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41205&attempt_id=c854839f-6ebc-4ae9-893b-6d0c532d37bd)

Attempted: qt5.qtlocation

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/05dkbxnryxqp53z08b9f7pjsbj3j4zkc-qtbase-5.10.1.drv
  /nix/store/lgghs6nb8k984ax3hq3dhyzfxdqb55c5-hook.drv
  /nix/store/23wz4yag4nx8darfffmm72vkrkzanbnl-qtsvg-5.10.1.drv
  /nix/store/j8c6x1al8qq8p9miraj8yjp8af4avvxm-qtxmlpatterns-5.10.1.drv
  /nix/store/z7lfkmc0sksg9j7n4mxqfbx45b2ngk9a-qtdeclarative-5.10.1.drv
  /nix/store/iijrj9zxg2k6mv9x7fhmqnw8vk5gi7d9-qtmultimedia-5.10.1.drv
  /nix/store/6pfh7k1m3239nz10iifmfzjfsk9s3gcy-qtlocation-5.10.1.drv
waiting for locks or build slots...
/nix/store/sa2jb0pm633h6ji7fryxk1x0v24k8cqx-qtlocation-5.10.1-bin
```
