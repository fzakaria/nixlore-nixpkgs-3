From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4 (backport 18.09)
Date: Thu, 13 Sep 2018 17:55:26 +0000
Message-ID: <46618.c421095920@nixpkgs.nixlore.dev>
In-Reply-To: <46618@nixpkgs.nixlore.dev>
References: <46618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46618#issuecomment-421095920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46618&attempt_id=fbafc5f0-b911-482f-b147-75e11788a0d4)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin
shrinking /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin/bin/grafana-cli
shrinking /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin/bin/grafana-server
shrinking /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin/bin/build
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin/bin
patching script interpreter paths in /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin
checking for references to /build in /nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/0bfjwm9h0i2xhsz8k2jf1mqh1g26zggw-grafana-5.2.4-bin
```
