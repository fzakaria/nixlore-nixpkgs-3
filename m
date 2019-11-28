From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuda: make cudatoolkit & cudnn packages overrideable
Date: Thu, 28 Nov 2019 15:20:29 +0000
Message-ID: <72826.c559531824@nixpkgs.nixlore.dev>
In-Reply-To: <72826@nixpkgs.nixlore.dev>
References: <72826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72826#issuecomment-559531824
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error
```
builder for '/nix/store/88l0mjgisahp4qrpymwm5nzal07iykdz-cudatoolkit-10.1.243.drv' failed with exit code 1; last 3 log lines:
  unpacking sources
  Creating directory pkg
  /nix/store/whpnlfj79vd8p175rp1bwg0x7wz5lmj1-stdenv-linux/setup: line 1301: cd: pkg/run_files: No such file or directory
```
