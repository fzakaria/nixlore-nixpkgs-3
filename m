From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.11.3 -> 1.12.0
Date: Fri, 21 Sep 2018 13:28:50 +0000
Message-ID: <47119.c423531048@nixpkgs.nixlore.dev>
In-Reply-To: <47119@nixpkgs.nixlore.dev>
References: <47119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47119#issuecomment-423531048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47119&attempt_id=cecfac8f-dfa9-410f-be65-8b448ff0b28c)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/wi05wcb3pm4j0nyz4hy415fbd6gn92q4-libinput-1.12.0/libexec/libinput/libinput-measure-touchpad-pressure: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/wi05wcb3pm4j0nyz4hy415fbd6gn92q4-libinput-1.12.0/libexec/libinput/libinput-measure-touch-size: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/wi05wcb3pm4j0nyz4hy415fbd6gn92q4-libinput-1.12.0/libexec/libinput/libinput-measure-fuzz: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/wi05wcb3pm4j0nyz4hy415fbd6gn92q4-libinput-1.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/riss8hcc9r4v8nimgp0q4khyb7n7q27d-libinput-1.12.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/riss8hcc9r4v8nimgp0q4khyb7n7q27d-libinput-1.12.0-dev/lib
patching script interpreter paths in /nix/store/riss8hcc9r4v8nimgp0q4khyb7n7q27d-libinput-1.12.0-dev
checking for references to /build in /nix/store/riss8hcc9r4v8nimgp0q4khyb7n7q27d-libinput-1.12.0-dev...
/nix/store/wi05wcb3pm4j0nyz4hy415fbd6gn92q4-libinput-1.12.0
```
