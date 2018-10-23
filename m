From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps: 0.9.24 -> 0.9.26
Date: Tue, 23 Oct 2018 17:43:53 +0000
Message-ID: <48889.c432348037@nixpkgs.nixlore.dev>
In-Reply-To: <48889@nixpkgs.nixlore.dev>
References: <48889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48889#issuecomment-432348037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48889&attempt_id=4a4fbab9-9ddc-42a3-804a-3452d5703773)

Attempted: caps

Partial log (click to expand)
```
install -d /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26/share/ladspa/rdf
install -m 644 caps.rdf /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26/share/ladspa/rdf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26
shrinking /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26/lib/ladspa/caps.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26/lib
patching script interpreter paths in /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26
checking for references to /build in /nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26...
/nix/store/6mpcy27ga5n54in3ghjqa0apk5sd48k1-caps-0.9.26
```
