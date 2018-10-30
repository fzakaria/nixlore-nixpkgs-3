From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.5.3 -> 3.6.1
Date: Tue, 30 Oct 2018 13:55:43 +0000
Message-ID: <49460.c434310286@nixpkgs.nixlore.dev>
In-Reply-To: <49460@nixpkgs.nixlore.dev>
References: <49460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49460#issuecomment-434310286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49460&attempt_id=ba3174c3-68ed-4264-aaba-84dd4dc044b3)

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
error: a 'i686-linux' is required to build '/nix/store/qri1rklf4i7a9iylqn3gzwafwpjhj1a9-python2.7-platformio-3.6.1.drv', but I am a 'aarch64-linux'
```
