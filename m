From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.78 -> 1.4.82
Date: Wed, 11 Jul 2018 18:33:59 +0000
Message-ID: <43371.c404268422@nixpkgs.nixlore.dev>
In-Reply-To: <43371@nixpkgs.nixlore.dev>
References: <43371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43371#issuecomment-404268422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43371&attempt_id=609beee7-ede4-4784-ab3a-18c937c2b9a6)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-batch.so (build ID 47d562d75ad601edfd272ce2c2589db54c6bdeb5)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-autoscaling-plans.so (build ID b99c5289566493156419c44d1d115e8f4d7af58f)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-autoscaling.so (build ID 0087d56eb7396bc94e3bf514dae92d070b408040)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-athena.so (build ID 0d8d7abfcd77e6e93b934983a4a11c761200c997)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-appsync.so (build ID 6e0616052256bb5b1090a2a26ce2bc562e40044d)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-appstream.so (build ID 367c8ea4eef87a287ceada71f97f8ce305365198)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-application-autoscaling.so (build ID 09dc326353b507c3db557b059b9291645b6903ee)
separating debug info from /nix/store/7lksssa20czhnh5kavwvsdd6d8nyhz55-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-apigateway.so (build ID 0e86d29f1afbd5b03482ed393834c549dbed0fdd)
building of '/nix/store/jrkyrpirbp21y33n0ms6bfx1i97gzx9d-aws-sdk-cpp-1.4.82.drv' timed out after 3600 seconds
error: build of '/nix/store/jrkyrpirbp21y33n0ms6bfx1i97gzx9d-aws-sdk-cpp-1.4.82.drv' failed
```
