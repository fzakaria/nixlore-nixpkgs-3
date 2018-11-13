From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Tue, 13 Nov 2018 04:11:07 +0000
Message-ID: <50293.c438128621@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438128621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=2f7ce95b-94b7-416e-b515-396b86e94b73)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
  AR Swiften/libSwiften.a
  RANLIB Swiften/libSwiften.a
  LINK Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot0x
/nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/ld: cannot find -lssl
/nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/ld: cannot find -lcrypto
collect2: error: ld returned 1 exit status
scons: *** [Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot0x] Error 1
scons: building terminated because of errors.
builder for '/nix/store/4db2j944pk6wvb2490w4jz41ql4wndq5-swiften-4.0.2.drv' failed with exit code 2
error: build of '/nix/store/4db2j944pk6wvb2490w4jz41ql4wndq5-swiften-4.0.2.drv', '/nix/store/69d4ghn6aqbwi2h4sgcdkv4jnc3hdw0m-mongodb-3.4.10.drv', '/nix/store/a6n9am38a1kqc3byi2fkxqaqa6ddk0rl-swift-im-4.0.2.drv' failed
```
