From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Wed, 24 Oct 2018 19:47:55 +0000
Message-ID: <49055.c432802952@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-432802952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=d5f45340-04d2-4f2f-bc11-c355c2ce81db)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
++ '[' -z '' ']'
++ return 0
+ set -u
+ eval 'set +o nounset'
++ set +o nounset
+ return 0
+ '[' -n '' ']'
+ exit 1
builder for '/nix/store/g0cnxwfnmcqmbl614djz94m80a6w0r04-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/g0cnxwfnmcqmbl614djz94m80a6w0r04-python3.6-pyarrow-0.11.0.drv' failed
```
