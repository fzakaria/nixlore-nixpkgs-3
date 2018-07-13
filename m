From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-adfs: init at 0.12.0
Date: Fri, 13 Jul 2018 02:59:56 +0000
Message-ID: <43458.c404711325@nixpkgs.nixlore.dev>
In-Reply-To: <43458@nixpkgs.nixlore.dev>
References: <43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43458#issuecomment-404711325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43458&attempt_id=31384856-3a56-43c3-9b42-3c9a93dd3f8a)

Attempted: python2Packages.aws-adfs, python3Packages.aws-adfs

Partial log (click to expand)
```
/tmp/nix-build-python3.6-aws-adfs-0.12.0.drv-0/aws-adfs-0.12.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0/lib  /nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0/bin 
patching script interpreter paths in /nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0
checking for references to /tmp/nix-build-python3.6-aws-adfs-0.12.0.drv-0 in /nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0...
wrapping `/nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0/bin/aws-adfs'...
/nix/store/knbs991sk33vngkfv3nji01b0wnnb79l-python2.7-aws-adfs-0.12.0
/nix/store/6f4sfsbi1b0q0asri0f0gd1kp074awhd-python3.6-aws-adfs-0.12.0
```
