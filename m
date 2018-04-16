From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onestepback: init at 0.98
Date: Mon, 16 Apr 2018 00:58:38 +0000
Message-ID: <38883.c381452708@nixpkgs.nixlore.dev>
In-Reply-To: <38883@nixpkgs.nixlore.dev>
References: <38883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38883#issuecomment-381452708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38883&attempt_id=1d5c40fa-95b0-4b66-bdd7-4f44982571f5)

Attempted: onestepback

Partial log (click to expand)
```
100  351k    0  351k    0     0   277k      0 --:--:--  0:00:01 --:--:-- 2663k
Archive:  /private/tmp/nix-build-onestepback-0.98.drv-0/file
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /private/tmp/nix-build-onestepback-0.98.drv-0/file or
        /private/tmp/nix-build-onestepback-0.98.drv-0/file.zip, and cannot find /private/tmp/nix-build-onestepback-0.98.drv-0/file.ZIP, period.
builder for '/nix/store/9clxr4krbs1k292dw99hsk0378f53ic0-onestepback-0.98.drv' failed with exit code 9
error: build of '/nix/store/9clxr4krbs1k292dw99hsk0378f53ic0-onestepback-0.98.drv' failed
```
