From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-okta: init at 0.19.0
Date: Fri, 10 Aug 2018 15:00:01 +0000
Message-ID: <44819.c412109123@nixpkgs.nixlore.dev>
In-Reply-To: <44819@nixpkgs.nixlore.dev>
References: <44819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44819#issuecomment-412109123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44819&attempt_id=8045db3f-d4e5-4d16-8086-51e82eb88cfc)

Attempted: aws-okta

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin
shrinking /nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin/bin/aws-okta
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin/bin
patching script interpreter paths in /nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin
checking for references to /build in /nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/kpk5zw1lxmg92kgns2g420y51xpw6x6l-aws-okta-0.19.0-bin
```
