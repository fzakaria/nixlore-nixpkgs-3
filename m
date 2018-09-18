From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.21.0 -> 1.21.1
Date: Tue, 18 Sep 2018 02:04:44 +0000
Message-ID: <46815.c422228893@nixpkgs.nixlore.dev>
In-Reply-To: <46815@nixpkgs.nixlore.dev>
References: <46815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46815#issuecomment-422228893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46815&attempt_id=44e8b1db-efcf-4f74-ace0-e488eb448ac5)

Attempted: enlightenment.efl, enlightenment.enlightenment, enlightenment.terminology

Partial log (click to expand)
```
shrinking /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4/bin/enlightenment_imc
shrinking /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4/bin/enlightenment
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4/lib  /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4/bin
patching script interpreter paths in /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4
/nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4...
/nix/store/k62yabkjrab61dx5f0s2sgr9xm16bw7j-efl-1.21.1
/nix/store/0yngz131i23wpndxpsvcgn28qrslppqf-enlightenment-0.22.4
/nix/store/0ipz3rm2w52v0fga5iapjahkkay34lzd-terminology-1.2.1
```
