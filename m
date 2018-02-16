From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflex: init at 0.2.0
Date: Fri, 16 Feb 2018 20:19:09 +0000
Message-ID: <35053.c366347112@nixpkgs.nixlore.dev>
In-Reply-To: <35053@nixpkgs.nixlore.dev>
References: <35053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35053#issuecomment-366347112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35053&attempt_id=4273ace3-6382-4969-b236-b040f4c334ee)

Partial log (click to expand)
```
error: while evaluating 'callPackageWith' at /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/lib/customisation.nix:113:35, called from /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/top-level/all-packages.nix:4421:12:
while evaluating 'makeOverridable' at /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/lib/customisation.nix:72:24, called from /home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/lib/customisation.nix:117:8:
getting status of '/home/borg/borg-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/7c6f434c-buildbox/pkgs/applications/development': No such file or directory
```
