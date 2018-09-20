From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.4 -> 4.3.5
Date: Thu, 20 Sep 2018 13:46:12 +0000
Message-ID: <46976.c423189026@nixpkgs.nixlore.dev>
In-Reply-To: <46976@nixpkgs.nixlore.dev>
References: <46976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46976#issuecomment-423189026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46976&attempt_id=79173cb6-69f2-4fb5-84c6-c55a160b541a)

Attempted: pulseeffects

Partial log (click to expand)
```
shrinking /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/lib/gstreamer-1.0/libgstpeautogain.so
shrinking /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/lib/gstreamer-1.0/libgstpeadapter.so
shrinking /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/lib/gstreamer-1.0/libgstpecrystalizer.so
shrinking /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/lib/gstreamer-1.0/libgstpeconvolver.so
shrinking /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/bin/.pulseeffects-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/lib  /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5/bin
patching script interpreter paths in /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5
checking for references to /build in /nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5...
/nix/store/38sxbdjd7wc1xb9d3pi5wdij1bmbgvbf-pulseeffects-4.3.5
```
