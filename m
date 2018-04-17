From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onestepback: init at 0.98
Date: Tue, 17 Apr 2018 02:25:11 +0000
Message-ID: <38883.c381810338@nixpkgs.nixlore.dev>
In-Reply-To: <38883@nixpkgs.nixlore.dev>
References: <38883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38883#issuecomment-381810338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38883&attempt_id=515656c0-9df5-4064-aa40-fc48f5393d53)

Attempted: onestepback

Partial log (click to expand)
```
100  350k    0  350k    0     0   149k      0 --:--:--  0:00:02 --:--:--  970k
Archive:  /build/file
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/file or
        /build/file.zip, and cannot find /build/file.ZIP, period.
builder for '/nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv' failed with exit code 9
error: build of '/nix/store/nbl1zvv22ggab1yf8kwprs9azjpc0ka7-onestepback-0.98.drv' failed
```
