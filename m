From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 11:58:58 +0000
Message-ID: <44342.c409901801@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409901801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44342&attempt_id=8045c047-6066-46d6-b086-3728dac0e8ac)

Attempted: tinyproxy

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-tinyproxy-1.8.4.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-tinyproxy-1.8.4.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4/sbin
patching script interpreter paths in /nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4
moving /nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4/sbin/* to /nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4/bin
/nix/store/lbljdqn2ac0a9f4sbz0wlrz5rswqqas0-tinyproxy-1.8.4
```
