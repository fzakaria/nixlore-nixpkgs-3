From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Wed, 21 Feb 2018 17:02:37 +0000
Message-ID: <33975.c367396363@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-367396363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33975&attempt_id=0e457526-62c1-4266-b5a3-50c87e65ae31)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0
shrinking /nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0/bin/gutenberg
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0/bin 
patching script interpreter paths in /nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0
checking for references to /tmp/nix-build-gutenberg-0.3.0.drv-0 in /nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0...
/nix/store/s7qsk9fz3zd4dngjh5a7d6aj5cfy1ddf-gutenberg-0.3.0
```
