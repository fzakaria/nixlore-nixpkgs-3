From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: init at 0.2.3
Date: Wed, 21 Feb 2018 02:06:08 +0000
Message-ID: <35074.c367189457@nixpkgs.nixlore.dev>
In-Reply-To: <35074@nixpkgs.nixlore.dev>
References: <35074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35074#issuecomment-367189457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35074&attempt_id=17c70be8-8cad-40d2-9fe1-fceb4e1fefa7)

Partial log (click to expand)
```
  /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c flock '/nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3/bin'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3/share/man/man1'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 man/flock.1 '/nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-flock-0.2.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3/bin
patching script interpreter paths in /nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3
/nix/store/ybsp7v5kwmw83m8jc1g8vin4iixzpkkg-flock-0.2.3
```
