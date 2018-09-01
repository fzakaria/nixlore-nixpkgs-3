From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: init at 1.0.4
Date: Sat, 01 Sep 2018 10:33:59 +0000
Message-ID: <45666.c417849358@nixpkgs.nixlore.dev>
In-Reply-To: <45666@nixpkgs.nixlore.dev>
References: <45666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45666#issuecomment-417849358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45666&attempt_id=ff87fd07-b3df-4d6d-8f80-b49844147140)

Attempted: pdftag

Partial log (click to expand)
```
Installing /build/source/data/pdftag.desktop to /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4/share/applications
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4
shrinking /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4/bin/pdftag
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4/bin
patching script interpreter paths in /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4
checking for references to /build in /nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4...
/nix/store/qxzysd7g9kwm600njl1zgg14452w1cx6-pdftag-1.0.4
```
