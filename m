From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180512 -> 20180519
Date: Mon, 21 May 2018 04:09:55 +0000
Message-ID: <40866.c390548115@nixpkgs.nixlore.dev>
In-Reply-To: <40866@nixpkgs.nixlore.dev>
References: <40866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40866#issuecomment-390548115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40866&attempt_id=efe54e9e-230c-4a50-b35d-e4d41427cf86)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519/bin
patching script interpreter paths in /nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519
/nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python"
/nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python"
checking for references to /build in /nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519...
/nix/store/q14nwvlmk6py82nxrc0bsyrmzjim46ia-chirp-daily-20180519
```
