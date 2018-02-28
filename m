From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RDY] pythonPackages.cmd2: 0.7.7 -> 0.8.0
Date: Wed, 28 Feb 2018 13:52:09 +0000
Message-ID: <35162.c369245202@nixpkgs.nixlore.dev>
In-Reply-To: <35162@nixpkgs.nixlore.dev>
References: <35162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35162#issuecomment-369245202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35162&attempt_id=547fe312-f89b-4501-8c57-58c4ff64153d)

Partial log (click to expand)
```
  /nix/store/wcawyijar1cyvql2ylmfbnrbcqc9rj6r-python2.7-cmd2-0.8.0.drv
building '/nix/store/wcawyijar1cyvql2ylmfbnrbcqc9rj6r-python2.7-cmd2-0.8.0.drv'...
unpacking sources
unpacking source archive /nix/store/3p6fijr42f00pzgayj6vwwqdagwpw6vx-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
patching sources
chmod: cannot access 'bin/bpcopy': No such file or directory
builder for '/nix/store/wcawyijar1cyvql2ylmfbnrbcqc9rj6r-python2.7-cmd2-0.8.0.drv' failed with exit code 1
error: build of '/nix/store/wcawyijar1cyvql2ylmfbnrbcqc9rj6r-python2.7-cmd2-0.8.0.drv' failed
```
