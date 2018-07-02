From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inav: init at 2.0.0-rc2; betaflight: 3.2.3 -> 3.4.0-rc4
Date: Mon, 02 Jul 2018 12:41:10 +0000
Message-ID: <40978.c401791309@nixpkgs.nixlore.dev>
In-Reply-To: <40978@nixpkgs.nixlore.dev>
References: <40978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40978#issuecomment-401791309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40978&attempt_id=0f870186-752b-4a63-9694-ec67701778d2)

Attempted: betaflight, inav

Partial log (click to expand)
```
/nix/store/bl2rcqq49gjzk2im4zhjz7j9m9whnvp5-gcc-arm-embedded-6-2017-q2-update/bin/arm-none-eabi-g++: line 1: ELF: not found
/nix/store/bl2rcqq49gjzk2im4zhjz7j9m9whnvp5-gcc-arm-embedded-6-2017-q2-update/bin/arm-none-eabi-g++: line 2: syntax error: unexpected "("
        from ./src/utils/build_stamp.rb:66:in `hash_config'
        from ./src/utils/build_stamp.rb:44:in `stamp'
        from ./src/utils/build_stamp.rb:89:in `<main>'
make[1]: *** [Makefile:311: obj/main/OMNIBUSF7/build.stamp] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:379: OMNIBUSF7] Error 2
builder for '/nix/store/nsv67pcnrpbyplxvm5pigzmiqiisgqcx-inav-2.0.0-rc2.drv' failed with exit code 2
error: build of '/nix/store/31555n8jqd510h1n6r4yhvwv5cnfj9j7-betaflight-3.4.0-rc4.drv', '/nix/store/nsv67pcnrpbyplxvm5pigzmiqiisgqcx-inav-2.0.0-rc2.drv' failed
```
