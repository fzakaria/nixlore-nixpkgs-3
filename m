From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Tue, 20 Feb 2018 09:57:05 +0000
Message-ID: <34706.c366925965@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#issuecomment-366925965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34706&attempt_id=3d18ed58-f5e7-4b85-b6c0-0f7098047eda)

Partial log (click to expand)
```
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 themes/default.xpm themes/ion.xpm themes/jumpnbump.xpm '/nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3/share/xjump/themes'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3/share/man/man6'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 xjump.6 '/nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3/share/man/man6'
make[1]: Leaving directory '/private/tmp/nix-build-xjump-2.9.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3/bin
patching script interpreter paths in /nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3
/nix/store/9l2jdsq9llwd39di3br1852ldy0kn8k9-xjump-2.9.3
```
