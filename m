From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Sat, 21 Nov 2015 13:32:43 +0000
Message-ID: <11018.c158640986@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-158640986
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The snapshot of the Nix package manager src that I used on both cases is part of the test case flash-card image:

```
/home/pi/mmmv_raspbian_t1/src/2015_11_xx_Nix_package_system.tar.bz2
```

I forgot to post the sha256 of the flash card image bz2, but it is 

```
c16eee6aca6a01c1e7cffa6de211428789aeebe1905903733cf6b403a6234c84
```

My CFLAGS and CXXFLAGS variable values:

```
-mtune=native -ftree-vectorize
```
