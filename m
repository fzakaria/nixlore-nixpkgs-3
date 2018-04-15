From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onestepback: init at 0.98
Date: Sun, 15 Apr 2018 19:05:26 +0000
Message-ID: <38883.c381430043@nixpkgs.nixlore.dev>
In-Reply-To: <38883@nixpkgs.nixlore.dev>
References: <38883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38883#issuecomment-381430043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38883&attempt_id=2e74d424-c612-46fb-a5a1-e7ba1eda15d9)

Attempted: onestepback

Partial log (click to expand)
```
100  351k    0  351k    0     0   159k      0 --:--:--  0:00:02 --:--:--  974k
Archive:  /build/file
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/file or
        /build/file.zip, and cannot find /build/file.ZIP, period.
builder for '/nix/store/w5czz1a9a28fivpc3sqk6sr00n09cy3a-onestepback-0.98.drv' failed with exit code 9
[31;1merror:[0m build of '/nix/store/w5czz1a9a28fivpc3sqk6sr00n09cy3a-onestepback-0.98.drv' failed
```
