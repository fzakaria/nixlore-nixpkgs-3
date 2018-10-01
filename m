From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Mon, 01 Oct 2018 00:42:40 +0000
Message-ID: <46674.c425764657@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#issuecomment-425764657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46674&attempt_id=568291ba-05cd-4e4f-ab28-a9e0f41de19f)

Attempted: mkspiffs, mkspiffs-presets.arduino-esp8266, mkspiffs-presets.arduino-esp32, mkspiffs-presets.esp-idf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3
shrinking /nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3/bin/mkspiffs
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3/bin
patching script interpreter paths in /nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3
checking for references to /build in /nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3...
/nix/store/qcf1gyingyvfwvw2j80927x1rshfpm5g-mkspiffs-0.2.3
/nix/store/f6z5g0lcyrfp6nrn30vf48wxgan4njr3-mkspiffs-0.2.3
/nix/store/qrd0k8zv3bfaap0657rskbzvfy97ghkm-mkspiffs-0.2.3
/nix/store/qhikr38fxc141kyam6z02g3p7s8vwikr-mkspiffs-0.2.3
```
