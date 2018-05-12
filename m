From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 01:39:11 +0000
Message-ID: <40391.c388521451@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#issuecomment-388521451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40391&attempt_id=8091dc62-5613-44cb-b908-a53b2e2ffb0d)

Attempted: truffleHog

Partial log (click to expand)
```
Successfully installed truffleHog-2.0.91
/build/truffleHog-2.0.91
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91/lib  /nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91/bin
patching script interpreter paths in /nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91
checking for references to /build in /nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91...
wrapping `/nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91/bin/trufflehog'...
/nix/store/idgw64adsh2mj9i7p410pp13z5jpkh28-truffleHog-2.0.91
```
