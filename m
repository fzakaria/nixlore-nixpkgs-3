From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.6 -> 1.0.8
Date: Thu, 03 Mar 2016 14:20:20 +0000
Message-ID: <13615.c191781571@nixpkgs.nixlore.dev>
In-Reply-To: <13615@nixpkgs.nixlore.dev>
References: <13615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13615#issuecomment-191781571
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I don't think the build error is related to this update.

```
Building debian binary...
Building debian package..../build.sh: 1: ./build.sh: dpkg: not found
builder for ‘/nix/store/pi0rsm8jdnxmsqzkgsyw6f1z5f8bcgqz-quicktun-2.2.4.drv’ failed with exit code 127
killing process 23334
killing process 13200
killing process 7012
[31;1merror:[0m build of ‘/nix/store/pi0rsm8jdnxmsqzkgsyw6f1z5f8bcgqz-quicktun-2.2.4.drv’ failed
```
