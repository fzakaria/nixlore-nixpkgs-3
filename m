From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Tue, 27 Nov 2018 17:26:06 +0000
Message-ID: <50925.c442145297@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-442145297
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello back @matthewbauer ,

I get 
```
  9987 checking for zlib... yes
  9988 checking for libzstd >= 1.0.0... yes
  9989 checking for a Python interpreter with version >= 3.4... none
  9990 configure: error: no suitable Python interpreter found
```

The python I get in the build env is 2.7.15. How did you get python3 w/ the settings above?

best.
