From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: init at 0.9.1
Date: Thu, 19 Apr 2018 17:03:27 +0000
Message-ID: <38806.c382809532@nixpkgs.nixlore.dev>
In-Reply-To: <38806@nixpkgs.nixlore.dev>
References: <38806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38806#issuecomment-382809532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38806&attempt_id=f13867ca-7da9-4ca6-80f9-c059f57947fa)

Attempted: dragonfly-reverb

Partial log (click to expand)
```
Switched to a new branch 'fetchgit'
Deleted remote-tracking branch origin/gh-pages (was c159351).
Deleted remote-tracking branch origin/master (was 495cb5f).
Deleted remote-tracking branch origin/vst-key-events (was 0393d1e).
Deleted remote-tracking branch origin/master (was bfd41a9).
Deleted remote-tracking branch origin/simplify-parameters (was 55a51f1).
Deleted remote-tracking branch origin/spectrogram (was d021e57).
fixed-output derivation produced path '/nix/store/8zcmnqaf86z4rhggwf86hnkqyakjxagm-dragonfly-reverb' with sha256 hash '1dn54xs2zllrpfjd2870g8z8pzyhn9w7rmqvrr50zy9zqzlirvv1' instead of the expected hash '1hji62sdf87sz38qgk7m6r42ak2a6s59q387qiakhnnykh3bp7vg'
cannot build derivation '/nix/store/6xmh5pg9v121nsn78ghz8qnx4djp2vqw-dragonfly-reverb-0.9.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6xmh5pg9v121nsn78ghz8qnx4djp2vqw-dragonfly-reverb-0.9.0.drv' failed
```
