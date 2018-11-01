From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.3 -> 3.6.1
Date: Thu, 01 Nov 2018 06:29:18 +0000
Message-ID: <49460.c434944796@nixpkgs.nixlore.dev>
In-Reply-To: <49460@nixpkgs.nixlore.dev>
References: <49460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49460#issuecomment-434944796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49460&attempt_id=b2ad3ec8-e367-44cb-a555-9bbad95d09f3)

Attempted: platformio

Partial log (click to expand)
```
applying patch /nix/store/s8vy0rphkkg0qxrhh02las9w60s6fg6l-fix-searchpath.patch
patching file platformio/util.py
Hunk #1 succeeded at 431 with fuzz 1 (offset 36 lines).
updateAutotoolsGnuConfigScriptsPhase
configuring
building
copying path '/nix/store/am52jmd5gpnc0ykn7q1ywwrrpcwhi1v6-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/3f7g71flhmd0jlqbcjjmbn5nlp98v65w-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dlx700d5hssg7x1a1zjhisr92km7pq1r-stdenv-linux' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/mwcajwiw41hh2d7sbrs232zcmna4is4w-python2.7-tox-3.2.1.drv', but I am a 'aarch64-linux'
```
