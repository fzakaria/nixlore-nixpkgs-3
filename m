From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iam-authenticator: init at 2018-07-29
Date: Fri, 10 Aug 2018 08:43:25 +0000
Message-ID: <44863.c412018069@nixpkgs.nixlore.dev>
In-Reply-To: <44863@nixpkgs.nixlore.dev>
References: <44863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44863#issuecomment-412018069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44863&attempt_id=81b0feeb-d24b-45b0-9324-49044f7514de)

Attempted: aws-iam-authenticator

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin
shrinking /nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin/bin/aws-iam-authenticator
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin/bin
patching script interpreter paths in /nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin
checking for references to /build in /nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/gbd9d0ji79fcis5pr2kryj2dpgrhzmlr-aws-iam-authenticator-2018-07-29-bin
```
