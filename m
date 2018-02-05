From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: cleanup, 1.3.3 -> 1.3.5
Date: Mon, 05 Feb 2018 13:30:23 +0000
Message-ID: <34214.c363084855@nixpkgs.nixlore.dev>
In-Reply-To: <34214@nixpkgs.nixlore.dev>
References: <34214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34214#issuecomment-363084855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34214&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/bin/ctest
shrinking /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/bin/cmake
shrinking /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/bin/cpack
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/bin 
patching script interpreter paths in /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2
/nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cmake-3.10.2.drv-0 in /nix/store/23x14fcwgm1c9mrnjjsgc30r7faq26w9-cmake-3.10.2...
```
