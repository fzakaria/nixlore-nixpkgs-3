From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.POE-Test-Loops: init at 1.360
Date: Wed, 28 Feb 2018 18:33:14 +0000
Message-ID: <36115.c369337042@nixpkgs.nixlore.dev>
In-Reply-To: <36115@nixpkgs.nixlore.dev>
References: <36115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36115#issuecomment-369337042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36115&attempt_id=425f2f0e-8b99-4753-8788-921d4aa5c18d)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9p0v6nn5pd0syvxcs473sx05c5s5wbf1-perl-POE-Test-Loops-1.360/lib  /nix/store/9p0v6nn5pd0syvxcs473sx05c5s5wbf1-perl-POE-Test-Loops-1.360/bin
patching script interpreter paths in /nix/store/9p0v6nn5pd0syvxcs473sx05c5s5wbf1-perl-POE-Test-Loops-1.360
checking for references to /build in /nix/store/9p0v6nn5pd0syvxcs473sx05c5s5wbf1-perl-POE-Test-Loops-1.360...
shrinking RPATHs of ELF executables and libraries in /nix/store/hpw3yr9ppq3myw7nnfy8icx7m00drs92-perl-POE-Test-Loops-1.360-devdoc
gzipping man pages under /nix/store/hpw3yr9ppq3myw7nnfy8icx7m00drs92-perl-POE-Test-Loops-1.360-devdoc/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/hpw3yr9ppq3myw7nnfy8icx7m00drs92-perl-POE-Test-Loops-1.360-devdoc
checking for references to /build in /nix/store/hpw3yr9ppq3myw7nnfy8icx7m00drs92-perl-POE-Test-Loops-1.360-devdoc...
/nix/store/9p0v6nn5pd0syvxcs473sx05c5s5wbf1-perl-POE-Test-Loops-1.360
```
