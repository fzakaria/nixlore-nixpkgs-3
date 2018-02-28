From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavemon: 0.8.1 -> 0.8.2
Date: Wed, 28 Feb 2018 05:19:32 +0000
Message-ID: <36089.c369124867@nixpkgs.nixlore.dev>
In-Reply-To: <36089@nixpkgs.nixlore.dev>
References: <36089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36089#issuecomment-369124867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36089&attempt_id=89922ffb-3054-46da-bb17-cab28a5f69db)

Partial log (click to expand)
```
/nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 0644 README.md NEWS THANKS AUTHORS COPYING ChangeLog /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2/share/wavemon
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2
shrinking /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2/bin/wavemon
gzipping man pages under /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2/bin 
patching script interpreter paths in /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2
checking for references to /tmp/nix-build-wavemon-0.8.2.drv-0 in /nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2...
/nix/store/kzknr8h49w4xv1qam0049r4ygd65vkab-wavemon-0.8.2
```
