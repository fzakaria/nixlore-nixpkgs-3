From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distcc: add libiberty as a buildInput
Date: Fri, 01 Apr 2016 14:37:57 +0000
Message-ID: <14259.c204419994@nixpkgs.nixlore.dev>
In-Reply-To: <14259@nixpkgs.nixlore.dev>
References: <14259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14259#issuecomment-204419994
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis error looks legit:

```
checking for expandargv in -liberty... no
configure: error: Cannot find libiberty
builder for ‘/nix/store/cvs2s8ll95hs758arhj1946prsc0dbnp-distcc-2016-02-24.drv’ failed with exit code 1
```
