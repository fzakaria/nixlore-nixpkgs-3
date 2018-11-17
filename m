From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Sat, 17 Nov 2018 07:41:06 +0000
Message-ID: <50490.c439596534@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-439596534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50490&attempt_id=a3e5b023-c520-462a-9e3c-77d1b639ec74)

Attempted: amass

Partial log (click to expand)
```
shrinking /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin/bin/amass.maltego
shrinking /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin/bin/amass.netdomains
shrinking /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin/bin/amass
shrinking /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin/bin/amass.db
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin/bin
patching script interpreter paths in /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin
checking for references to /build in /nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/5x70y9gd9x75mnlyfldh8540ab8rnfxa-amass-2.8.0-bin
```
