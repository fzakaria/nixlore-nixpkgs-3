From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 17:02:26 +0000
Message-ID: <47778.c426716171@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426716171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47778&attempt_id=39fc681c-2b88-4f6d-ba7e-1ae9ffaf5d8f)

Attempted: j

Partial log (click to expand)
```
./domake.sh: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
building  /build/bld/j64/bin/jconsole
output in /build/bld/j64/bin/build_jconsole.txt
/build/source/jsrc/jeload.c:214:3: warning: ignoring return value of 'getcwd', declared with attribute warn_unused_result [-Wunused-result]
building  /build/bld/j64/bin/libj.so
output in /build/bld/j64/bin/build_libj.so.txt

running tests
builder for '/nix/store/73bppvsm0dvbrwkrcxahgpabm1q06kyi-j-807.drv' failed with exit code 1
error: build of '/nix/store/73bppvsm0dvbrwkrcxahgpabm1q06kyi-j-807.drv' failed
```
