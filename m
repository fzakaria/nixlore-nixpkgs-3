From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Sat, 22 Sep 2018 14:56:23 +0000
Message-ID: <46674.c423749722@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#issuecomment-423749722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46674&attempt_id=3dd4241f-304b-4b95-81ed-fe6e87ce776f)

Attempted: mkspiffs, mkspiffs-presets.arduino-esp8266, mkspiffs-presets.arduino-esp32, mkspiffs-presets.esp-idf

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8rcj9miyf6camdwvx87wn74n5xcdlng-mkspiffs-0.2.3/bin
patching script interpreter paths in /nix/store/d8rcj9miyf6camdwvx87wn74n5xcdlng-mkspiffs-0.2.3
patching script interpreter paths in /nix/store/jlvr0smc2kj4f5m6xkc8h7wg1z3rhhyd-mkspiffs-0.2.3
checking for references to /build in /nix/store/jlvr0smc2kj4f5m6xkc8h7wg1z3rhhyd-mkspiffs-0.2.3...
checking for references to /build in /nix/store/d8rcj9miyf6camdwvx87wn74n5xcdlng-mkspiffs-0.2.3...
/nix/store/cr6n6d8qg0kp3lnbjrcyvl7y9ji77vsd-mkspiffs-0.2.3
/nix/store/92y0llfm9pqcv2rp3binal0jdp92l0lf-mkspiffs-0.2.3
/nix/store/d8rcj9miyf6camdwvx87wn74n5xcdlng-mkspiffs-0.2.3
/nix/store/jlvr0smc2kj4f5m6xkc8h7wg1z3rhhyd-mkspiffs-0.2.3
```
