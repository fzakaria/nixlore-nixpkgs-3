From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc,gcc8: {revert gcc to gcc7, mark gcc8 as broken} on Darwin
Date: Tue, 15 May 2018 13:50:39 +0000
Message-ID: <40519.c389173771@nixpkgs.nixlore.dev>
In-Reply-To: <40519@nixpkgs.nixlore.dev>
References: <40519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40519#issuecomment-389173771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40519&attempt_id=a323ddd8-4a80-430b-9aa7-37311cce9e43)

Attempted: gcc, gcc8

Partial log (click to expand)
```
copying path '/nix/store/33c8a50j2y88fdphfad4djwh15d83k57-gmp-6.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cri63x8l32bc8xd9mjdh82yj83zilzp7-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n36n105sl9q941j7i3dgjyy14q6pfgf8-mpfr-3.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/h1cyqczm4nhki42s3594jmnhw98v42w7-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/l1a62azcp0sg6j7xx2qz99ws7d0487cr-gcc-8.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z3vgm02abfsyz3km7g5lrz5gryvp3zs3-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/0mj9rpg0sy6hq6npqni0hm8f5vykskv9-gcc-wrapper-8.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w8hl7hhqi1p0ps3fdx6xmcv4knzax1p5-gcc-wrapper-8.1.0' from 'https://cache.nixos.org'...
/nix/store/w8hl7hhqi1p0ps3fdx6xmcv4knzax1p5-gcc-wrapper-8.1.0
/nix/store/0mj9rpg0sy6hq6npqni0hm8f5vykskv9-gcc-wrapper-8.1.0
```
