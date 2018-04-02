From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.37 -> 6.0.38
Date: Mon, 02 Apr 2018 15:30:54 +0000
Message-ID: <38335.c377956159@nixpkgs.nixlore.dev>
In-Reply-To: <38335@nixpkgs.nixlore.dev>
References: <38335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38335#issuecomment-377956159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38335&attempt_id=7be6f258-25b5-4c05-b334-0e4ab64fcab7)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38
shrinking /nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38/bin/praat
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38/bin
patching script interpreter paths in /nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38
checking for references to /build in /nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38...
/nix/store/ip7a4lqz98n8dx635131vi3pijyv3kci-praat-6.0.38
```
