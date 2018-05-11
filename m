From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.9.0 -> 0.9.1
Date: Fri, 11 May 2018 11:18:29 +0000
Message-ID: <40335.c388335764@nixpkgs.nixlore.dev>
In-Reply-To: <40335@nixpkgs.nixlore.dev>
References: <40335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40335#issuecomment-388335764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40335&attempt_id=f54dd942-dd05-46a0-951c-5adc72ed8cb2)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/bin/.kitty-wrapped
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/lib  /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/bin
patching script interpreter paths in /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1
/nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1...
/nix/store/z4jifsi5kkrhl5wzmk88h6wnh6bmiirg-kitty-0.9.1
```
