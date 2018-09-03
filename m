From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: set boost version to 1.66
Date: Mon, 03 Sep 2018 22:09:45 +0000
Message-ID: <46014.c418198758@nixpkgs.nixlore.dev>
In-Reply-To: <46014@nixpkgs.nixlore.dev>
References: <46014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46014#issuecomment-418198758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46014&attempt_id=f4e54b4a-a679-4e19-876b-21f2f1804132)

Attempted: gnss-sdr

Partial log (click to expand)
```
shrinking /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/bin/front-end-cal
shrinking /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/bin/volk_gnsssdr-config-info
shrinking /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/bin/volk_gnsssdr_profile
shrinking /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/bin/gnss-sdr
gzipping man pages under /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9/bin
patching script interpreter paths in /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9
checking for references to /build in /nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9...
/nix/store/1qazh3mfvdb98f0bqlza761wigmlbspj-gnss-sdr-0.0.9
```
