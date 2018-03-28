From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.phc-intel: 0.4.0-rev24 -> 0.4.0-rev25
Date: Wed, 28 Mar 2018 20:46:21 +0000
Message-ID: <38016.c377030469@nixpkgs.nixlore.dev>
In-Reply-To: <38016@nixpkgs.nixlore.dev>
References: <38016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38016#issuecomment-377030469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38016&attempt_id=40e4da60-5247-4e4b-9f25-ee0f8293770d)

Attempted: linuxPackages.phc-intel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30
shrinking /nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30/lib/modules/4.14.30/extra/phc-intel.ko
wrong ELF type
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30/lib
patching script interpreter paths in /nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30
checking for references to /tmp/nix-build-linux-phc-intel-0.4.0-rev25-4.14.30.drv-0 in /nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30...
wrong ELF type
/nix/store/28cc0q2npjgm4n78g75vd87vwnmxhhf0-linux-phc-intel-0.4.0-rev25-4.14.30
```
