From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 14:08:06 +0000
Message-ID: <45624.c415971728@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415971728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=78bddb67-a5ce-4474-8589-27540781e499)

Attempted: extract_url

Partial log (click to expand)
```
install flags: SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash prefix=\$\(out\) install
/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: ./extract_url.pl: /usr/bin/env: bad interpreter: No such file or directory
perl -cw extract_url.pl
extract_url.pl syntax OK
# target: install-bin - Install programs
/usr/bin/install -m 755 -d /nix/store/sciqkzmnwplk93gfkxcd6hbbqgs7ib10-extract_url-1.6.2/bin
/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: /usr/bin/install: No such file or directory
make: *** [Makefile:149: install-bin] Error 127
builder for '/nix/store/86a3gny2v3s60arna2gw6sd0g5f0qjqj-extract_url-1.6.2.drv' failed with exit code 2
error: build of '/nix/store/86a3gny2v3s60arna2gw6sd0g5f0qjqj-extract_url-1.6.2.drv' failed
```
