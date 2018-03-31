From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 11:24:45 +0000
Message-ID: <38199.c377686142@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377686142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=056f4fe9-4b61-4574-b716-9b80148b6ad4)

Attempted: nspr

Partial log (click to expand)
```
cannot build derivation '/nix/store/9lw9z7w4kn10ipyzxhl5kavlbpxr9nhx-apple-framework-IOKit.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cr6ljb2a7akj8qf4f9c98jlw7xjvmvkx-apple-framework-NetFS.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xw3sikhb1xx5bw4ps9s025drvp33j5lb-apple-framework-OpenDirectory.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s1r8fysw6fwxjfcw1gjhnhq8aax92lam-apple-framework-CoreAudio.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hykrpjlf7vdhld3ryq73yqjhf4z1x37x-apple-framework-DiskArbitration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/n06h4bvgd1xsr276h1k036jv9xayza2g-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cr5hcsfzf7g561g8mmv8dyv0wc6zrs40-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cb8nxhiyia7baj6bznllfr8jfk3n6m02-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/rc45r40zakbzgi08ss4lpxq4wbd7c62k-nspr-4.19.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rc45r40zakbzgi08ss4lpxq4wbd7c62k-nspr-4.19.drv' failed
```
