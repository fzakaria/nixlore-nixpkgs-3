From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openh264: 1.7.0 -> 1.8.0
Date: Wed, 31 Oct 2018 19:33:32 +0000
Message-ID: <49544.c434818977@nixpkgs.nixlore.dev>
In-Reply-To: <49544@nixpkgs.nixlore.dev>
References: <49544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49544#issuecomment-434818977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49544&attempt_id=49b60ee7-1b2f-4120-b016-fa66d8ca2e6e)

Attempted: linphone, mediastreamer-openh264

Partial log (click to expand)
```
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/bin/.helloworld-wrapped
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/bin/.xml2lpc_test-wrapped
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/bin/.linphonec-wrapped
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/bin/.notify-wrapped
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/lib/liblinphone++.so.9
shrinking /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/lib/liblinphone.so.9
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/lib  /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0/bin
patching script interpreter paths in /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0
checking for references to /build in /nix/store/1iq9x9bscp7p5hkd2f84c1rdv279qpj2-linphone-3.12.0...
```
