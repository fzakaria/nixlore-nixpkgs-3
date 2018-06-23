From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.3 -> 0.1.4
Date: Sat, 23 Jun 2018 20:31:18 +0000
Message-ID: <42459.c399708890@nixpkgs.nixlore.dev>
In-Reply-To: <42459@nixpkgs.nixlore.dev>
References: <42459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42459#issuecomment-399708890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42459&attempt_id=d13f3d61-7825-4808-8cec-f88ee4e91e18)

Attempted: pony-stable

Partial log (click to expand)
```
Linking build/release/stable
installing
mkdir -p /nix/store/j0g4c6lvjwqbjkpb28mcr6ynm0wjdhq8-pony-stable-0.1.4/bin
cp build/release/stable /nix/store/j0g4c6lvjwqbjkpb28mcr6ynm0wjdhq8-pony-stable-0.1.4/bin
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0g4c6lvjwqbjkpb28mcr6ynm0wjdhq8-pony-stable-0.1.4/bin
patching script interpreter paths in /nix/store/j0g4c6lvjwqbjkpb28mcr6ynm0wjdhq8-pony-stable-0.1.4
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: fork: retry: Resource temporarily unavailable
/nix/store/j0g4c6lvjwqbjkpb28mcr6ynm0wjdhq8-pony-stable-0.1.4
```
