From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-googlecloudprint: init at 20160502
Date: Sun, 07 Oct 2018 13:18:04 +0000
Message-ID: <48002.c427652858@nixpkgs.nixlore.dev>
In-Reply-To: <48002@nixpkgs.nixlore.dev>
References: <48002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48002#issuecomment-427652858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48002&attempt_id=7ad0afd8-050d-41fc-a7e0-5b99b717f40e)

Attempted: cups-googlecloudprint

Partial log (click to expand)
```
/nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 755 ./testing/listdrivefiles.py /nix/store/8nrc60szgg5ghxpmyc8nd8qlsjbpfgka-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/
/nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 ./testing/testfiles/* /nix/store/8nrc60szgg5ghxpmyc8nd8qlsjbpfgka-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/testfiles/
/nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 ./selinux/* /nix/store/8nrc60szgg5ghxpmyc8nd8qlsjbpfgka-cups-googlecloudprint-20160502/share/cloudprint-cups/selinux/
/nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 ./oauth2client/*.py /nix/store/8nrc60szgg5ghxpmyc8nd8qlsjbpfgka-cups-googlecloudprint-20160502/share/cloudprint-cups/oauth2client/
mkdir -p /Library/LaunchDaemons/
/nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 ./launchd/* /Library/LaunchDaemons/
install: cannot create regular file '/Library/LaunchDaemons/cupscloudprint.plist': Permission denied
make: *** [Makefile:34: install] Error 1
builder for '/nix/store/ly5gbqashma0x14fw6rrbsgz8dqgnl8h-cups-googlecloudprint-20160502.drv' failed with exit code 2
error: build of '/nix/store/ly5gbqashma0x14fw6rrbsgz8dqgnl8h-cups-googlecloudprint-20160502.drv' failed
```
