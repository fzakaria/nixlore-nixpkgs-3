From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 22:30:45 +0000
Message-ID: <44756.c411574205@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411574205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44756&attempt_id=1eec8630-9666-4688-846e-6b336b55818d)

Attempted: python2.pkgs.pysrim, python3.pkgs.pysrim

Partial log (click to expand)
```
Successfully installed pysrim-0.5.8
/tmp/nix-build-python3.6-pysrim-0.5.8.drv-0/pysrim-0.5.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3rs2sdmkkjylydb3s7d091b01m6wh2sg-python3.6-pysrim-0.5.8
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rs2sdmkkjylydb3s7d091b01m6wh2sg-python3.6-pysrim-0.5.8/lib 
patching script interpreter paths in /nix/store/3rs2sdmkkjylydb3s7d091b01m6wh2sg-python3.6-pysrim-0.5.8
checking for references to /tmp/nix-build-python3.6-pysrim-0.5.8.drv-0 in /nix/store/3rs2sdmkkjylydb3s7d091b01m6wh2sg-python3.6-pysrim-0.5.8...
/nix/store/kpa7qk3ask57gagw6q3arggyvgd6pmhx-python2.7-pysrim-0.5.8
/nix/store/3rs2sdmkkjylydb3s7d091b01m6wh2sg-python3.6-pysrim-0.5.8
```
