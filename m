From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Sat, 22 Sep 2018 14:52:43 +0000
Message-ID: <46674.c423749486@nixpkgs.nixlore.dev>
In-Reply-To: <46674@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#issuecomment-423749486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46674&attempt_id=15587bfe-b355-4607-a251-b8782b034a5c)

Attempted: mkspiffs, mkspiffs-presets.arduino-esp8266, mkspiffs-presets.arduino-esp32, mkspiffs-presets.esp-idf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3
shrinking /nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3/bin/mkspiffs
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3/bin
patching script interpreter paths in /nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3
checking for references to /build in /nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3...
/nix/store/jxs1rd5n7g1gha3x8d7sfzj8qpi2ga5b-mkspiffs-0.2.3
/nix/store/kvdvw2ky489rjz00ngrzxg0va9kijr5v-mkspiffs-0.2.3
/nix/store/ngx3n33v4lnd6r22phzfds8cpy5qhf7c-mkspiffs-0.2.3
/nix/store/ji2x8i36ywxyxmqwy8wak5m42fykz2b6-mkspiffs-0.2.3
```
