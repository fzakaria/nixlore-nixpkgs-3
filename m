From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: 18.04.1 -> 18.06.0
Date: Tue, 19 Jun 2018 16:02:38 +0000
Message-ID: <42248.c398453498@nixpkgs.nixlore.dev>
In-Reply-To: <42248@nixpkgs.nixlore.dev>
References: <42248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42248#issuecomment-398453498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42248&attempt_id=2a1b1bc4-9d76-42db-b531-fe7c30de9665)

Attempted: limesuite

Partial log (click to expand)
```
shrinking /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/bin/LimeSuiteGUI
shrinking /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/lib/SoapySDR/modules0.6/libLMS7Support.so
shrinking /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/lib/libLimeSuite.so.18.06.0
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/lib  /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/bin
patching script interpreter paths in /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0
/nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/share/Lime/Desktop/uninstall: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0/share/Lime/Desktop/install: interpreter directive changed from "/bin/bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0...
/nix/store/43k7k4zpy0si9i8gnwsqirfllrz860br-limesuite-18.06.0
```
