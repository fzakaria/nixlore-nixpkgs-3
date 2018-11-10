From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hebcal: 4.14 -> 4.15
Date: Sat, 10 Nov 2018 00:36:08 +0000
Message-ID: <50093.c437537997@nixpkgs.nixlore.dev>
In-Reply-To: <50093@nixpkgs.nixlore.dev>
References: <50093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50093#issuecomment-437537997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50093&attempt_id=6192c0d1-a1e5-45f0-950c-e269750fd416)

Attempted: hebcal

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15
shrinking /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15/bin/hebcal
gzipping man pages under /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15/bin
patching script interpreter paths in /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15
checking for references to /build in /nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15...
/nix/store/ki3ksdvmjdf6fajy07jrfkxzlwx4xcqp-hebcal-4.15
```
