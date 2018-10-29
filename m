From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speex: 1.2rc2 -> 1.2.0
Date: Mon, 29 Oct 2018 16:05:08 +0000
Message-ID: <49305.c433969646@nixpkgs.nixlore.dev>
In-Reply-To: <49305@nixpkgs.nixlore.dev>
References: <49305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49305#issuecomment-433969646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49305&attempt_id=d4257f29-0119-44ba-a62f-6bee6f7b0ee8)

Attempted: speex

Partial log (click to expand)
```
cannot build derivation '/nix/store/g70mblgkpb90qy76gzk5z6203dnqzdz8-help2man-1.47.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/asqhz9s1gfdzfgy9dyn5vhcwvfysdj20-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6rk49vhx8qgxb74pj3xdrk0xh49117j0-nghttp2-1.34.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/vzmw1sfvx0nj8gprq3z1ljab13lcshyn-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/w9r4hz652hkxhhgbjm99dzvpjkizi2x5-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cysjhfm5wf8qv7b62qj9yk9y2cwg8fkl-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/pqb0y1s80dnlsihdqyf29scv8kppwicz-speex-1.2.0.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/22f4ihlp1j0dwr49x0ysdvnn0qsq4f9r-speexdsp-1.2rc3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2c2swlainbi2vbsqbwqkj09lbpj3zpbc-speex-1.2.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/2c2swlainbi2vbsqbwqkj09lbpj3zpbc-speex-1.2.0.drv' failed
```
