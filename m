From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: 1.2.1 -> 1.3
Date: Sat, 27 Oct 2018 04:17:36 +0000
Message-ID: <49208.c433589227@nixpkgs.nixlore.dev>
In-Reply-To: <49208@nixpkgs.nixlore.dev>
References: <49208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49208#issuecomment-433589227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49208&attempt_id=c602cd8a-778b-4832-b760-bcd88bd6e473)

Attempted: libopus

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98fnrvcf0r462ra4srd9krrn5vp7sydb-libopus-1.3/lib
patching script interpreter paths in /nix/store/98fnrvcf0r462ra4srd9krrn5vp7sydb-libopus-1.3
checking for references to /build in /nix/store/98fnrvcf0r462ra4srd9krrn5vp7sydb-libopus-1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/yijda18wnr58isc10c83nqhyqbg6df98-libopus-1.3-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yijda18wnr58isc10c83nqhyqbg6df98-libopus-1.3-dev/lib
patching script interpreter paths in /nix/store/yijda18wnr58isc10c83nqhyqbg6df98-libopus-1.3-dev
checking for references to /build in /nix/store/yijda18wnr58isc10c83nqhyqbg6df98-libopus-1.3-dev...
/nix/store/98fnrvcf0r462ra4srd9krrn5vp7sydb-libopus-1.3
```
