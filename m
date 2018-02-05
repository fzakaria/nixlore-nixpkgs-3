From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhash: 1.3.3 -> 2018-02-05
Date: Mon, 05 Feb 2018 15:12:07 +0000
Message-ID: <34627.c363113368@nixpkgs.nixlore.dev>
In-Reply-To: <34627@nixpkgs.nixlore.dev>
References: <34627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34627#issuecomment-363113368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34627&attempt_id=f90c0223-d7dc-4540-a111-a9076d05d0c3)

Partial log (click to expand)
```
shrinking /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/bin/ctest
shrinking /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/bin/cpack
shrinking /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/bin/cmake
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/bin 
patching script interpreter paths in /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2
/nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cmake-3.10.2.drv-0 in /nix/store/m17222iq8gp4zkzmxrwm2jkwcwnrfsls-cmake-3.10.2...
```
