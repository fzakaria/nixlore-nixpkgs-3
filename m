From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.1 -> 2.2.2
Date: Sun, 25 Feb 2018 10:21:12 +0000
Message-ID: <35523.c368298212@nixpkgs.nixlore.dev>
In-Reply-To: <35523@nixpkgs.nixlore.dev>
References: <35523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35523#issuecomment-368298212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35523&attempt_id=f69c190c-8827-42d7-a3db-968458ef3412)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2
shrinking /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2/bin/audacity
gzipping man pages under /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2/bin 
patching script interpreter paths in /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2
checking for references to /tmp/nix-build-audacity-2.2.2.drv-0 in /nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2...
/nix/store/hwpxlv5f9bhifsxkza6dimqic56hsb13-audacity-2.2.2
```
