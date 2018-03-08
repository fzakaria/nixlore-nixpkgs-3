From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.14.10 -> 1.14.12
Date: Thu, 08 Mar 2018 15:41:07 +0000
Message-ID: <36487.c371525463@nixpkgs.nixlore.dev>
In-Reply-To: <36487@nixpkgs.nixlore.dev>
References: <36487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36487#issuecomment-371525463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36487&attempt_id=bb6734d6-0bfe-48bc-8a91-02b871546110)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/36vw78hi56g4sshb59z3cy4gxm8lcl5g-cairo-1.14.12-dev/lib  /nix/store/36vw78hi56g4sshb59z3cy4gxm8lcl5g-cairo-1.14.12-dev/bin 
patching script interpreter paths in /nix/store/36vw78hi56g4sshb59z3cy4gxm8lcl5g-cairo-1.14.12-dev
/nix/store/36vw78hi56g4sshb59z3cy4gxm8lcl5g-cairo-1.14.12-dev/bin/cairo-trace: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-cairo-1.14.12.drv-0 in /nix/store/36vw78hi56g4sshb59z3cy4gxm8lcl5g-cairo-1.14.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/c34grcn84a01v2grkw7sdbckj8g31qa3-cairo-1.14.12-devdoc
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c34grcn84a01v2grkw7sdbckj8g31qa3-cairo-1.14.12-devdoc
checking for references to /tmp/nix-build-cairo-1.14.12.drv-0 in /nix/store/c34grcn84a01v2grkw7sdbckj8g31qa3-cairo-1.14.12-devdoc...
/nix/store/bcgqq41zr4h4yp3ypasz5yj2ng92l1xq-cairo-1.14.12
```
