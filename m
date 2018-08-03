From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: init at 0.2.6
Date: Fri, 03 Aug 2018 12:00:07 +0000
Message-ID: <43720.c410232442@nixpkgs.nixlore.dev>
In-Reply-To: <43720@nixpkgs.nixlore.dev>
References: <43720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43720#issuecomment-410232442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43720&attempt_id=8ab9302d-e342-4791-b6b9-d94e065c6768)

Attempted: python2.pkgs.imgaug, python3.pkgs.imgaug

Partial log (click to expand)
```
Successfully installed imgaug-0.2.6
/build/imgaug-0.2.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fx958h5000w6whs85rzpwhhlpcqs4icf-python3.6-imgaug-0.2.6
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fx958h5000w6whs85rzpwhhlpcqs4icf-python3.6-imgaug-0.2.6/lib
patching script interpreter paths in /nix/store/fx958h5000w6whs85rzpwhhlpcqs4icf-python3.6-imgaug-0.2.6
checking for references to /build in /nix/store/fx958h5000w6whs85rzpwhhlpcqs4icf-python3.6-imgaug-0.2.6...
/nix/store/0phyzwsr7wb2kaf1c7714qw8rgs4mcsw-python2.7-imgaug-0.2.6
/nix/store/fx958h5000w6whs85rzpwhhlpcqs4icf-python3.6-imgaug-0.2.6
```
