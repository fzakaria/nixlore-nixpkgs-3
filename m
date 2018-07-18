From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: more fixes to tests
Date: Wed, 18 Jul 2018 13:05:41 +0000
Message-ID: <43700.c405923273@nixpkgs.nixlore.dev>
In-Reply-To: <43700@nixpkgs.nixlore.dev>
References: <43700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43700#issuecomment-405923273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43700&attempt_id=5f919e05-4dc6-45fc-b62e-e80660f37755)

Attempted: at-spi2-atk, at-spi2-core, fribidi, libnice, librdf

Partial log (click to expand)
```
shrinking /nix/store/8h1hwj8n8qj7l14xqqx0wccjrr8zinm5-liblrdf-0.5.0/lib/liblrdf.so.2.0.0
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8h1hwj8n8qj7l14xqqx0wccjrr8zinm5-liblrdf-0.5.0/lib
patching script interpreter paths in /nix/store/8h1hwj8n8qj7l14xqqx0wccjrr8zinm5-liblrdf-0.5.0
checking for references to /build in /nix/store/8h1hwj8n8qj7l14xqqx0wccjrr8zinm5-liblrdf-0.5.0...
/nix/store/9p1pps6g3xbw8ig8ygw86zfjqqd2bjk2-at-spi2-atk-2.26.2
/nix/store/0zcz5wymxc2nnyxqnq6kn5zgqn26vq83-at-spi2-core-2.28.0
/nix/store/jqybygz1k9by0pz099bg2xprd0rp5j19-fribidi-1.0.4
/nix/store/5l36vk8625qmh77mg7g7jg13zczd9dda-libnice-0.1.14
/nix/store/8h1hwj8n8qj7l14xqqx0wccjrr8zinm5-liblrdf-0.5.0
```
