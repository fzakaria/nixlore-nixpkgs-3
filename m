From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tracking] aarch64 build on Packet Type 2A
Date: Mon, 20 Nov 2017 11:25:52 +0000
Message-ID: <31606.c345668394@nixpkgs.nixlore.dev>
In-Reply-To: <31606@nixpkgs.nixlore.dev>
References: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606#issuecomment-345668394
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm, crap. LKL gives:~~
````
make: Entering directory '/tmp/nix-build-lkl-2017-08-09.drv-0/linux-083cdeece0577635d523244dcf0da86074e23e4e-src/tools/lkl'
Makefile:82: *** Unrecognized platform: elf64-littleaarch64.  Stop.
````
Edit: Ignore that, I tried to build and old lkl as I failed to upgrade nixpkgs. Latest LKL builds fine.
