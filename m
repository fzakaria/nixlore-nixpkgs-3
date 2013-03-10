From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox seems to have a runtime dependency on "which"
Date: Sun, 10 Mar 2013 12:36:37 +0000
Message-ID: <267.c14680629@nixpkgs.nixlore.dev>
In-Reply-To: <267@nixpkgs.nixlore.dev>
References: <267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267#issuecomment-14680629
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: Sorry for bad formulations, for shell scripts it's clear. I only meant other cases where it might be more difficult to change.

Dependencies don't matter much in any case. Bash is everywhere and `which` only has a few kilobytes.

And sorry for confusion about bash closure... it's the non-interactive version there:
```
$ nix-store -qR /nix/store/yw62q6acrpjnx2r1zg9bzsn7xld1y00s-bash-4.2-p42
/nix/store/i99lwxcjhkycy71qj8dj2v7kkm4bjshl-linux-headers-3.7.1
/nix/store/zpr8jdx10napidkyz62f3nzl5fm87jyr-glibc-2.17
/nix/store/yw62q6acrpjnx2r1zg9bzsn7xld1y00s-bash-4.2-p42
```
