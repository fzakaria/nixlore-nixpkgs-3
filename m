From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Fri, 20 Nov 2015 03:37:49 +0000
Message-ID: <11018.c158269886@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-158269886
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assembled a [test case](http://temporary.softf1.com/2015/2015_11_19_NixOS_nixpkgs_flsaw_11018_test_case_1.img.bz2) (~2.5GiB). The 2.5GiB bz2 is actually ~8GiB after unpacking. It is a flash card image for ~8GiB size flash card. It's a raspbian distro with plain administration based customizations.
```
user: pi
password: raspberry
```
Further instructions reside at the
```
/home/pi/<you'll figure it out>
```
The raspberry Pi was the single core based version that has about 512MiB of RAM. In addition to the ~8GiB (OK to be bigger than that) flash card and the Raspberry Pi, some USB-storage is needed.
