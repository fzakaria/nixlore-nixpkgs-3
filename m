From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs1770gain: 0.4.12 -> 0.5.0
Date: Wed, 17 Oct 2018 16:32:08 +0000
Message-ID: <48628.c430698337@nixpkgs.nixlore.dev>
In-Reply-To: <48628@nixpkgs.nixlore.dev>
References: <48628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48628#issuecomment-430698337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48628&attempt_id=ebdd55a4-704a-41d4-aa3e-c1d22aaaac4d)

Attempted: bs1770gain

The following builds were skipped because they don't evaluate on x86_64-darwin: beets

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-bs1770gain-0.5.0.drv-0/bs1770gain-0.5.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-bs1770gain-0.5.0.drv-0/bs1770gain-0.5.0'
make[1]: Leaving directory '/private/tmp/nix-build-bs1770gain-0.5.0.drv-0/bs1770gain-0.5.0'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3h6mxxnla24bl53ns9n52spfry9z222w-bs1770gain-0.5.0/bin
patching script interpreter paths in /nix/store/3h6mxxnla24bl53ns9n52spfry9z222w-bs1770gain-0.5.0
/nix/store/3h6mxxnla24bl53ns9n52spfry9z222w-bs1770gain-0.5.0
```
