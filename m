From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: init at 0.4.0
Date: Sun, 10 Jun 2018 22:22:32 +0000
Message-ID: <41726.c396086797@nixpkgs.nixlore.dev>
In-Reply-To: <41726@nixpkgs.nixlore.dev>
References: <41726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41726#issuecomment-396086797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41726&attempt_id=4cf10b49-2867-4863-8534-605d177d7b00)

Attempted: dwm-status

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0
shrinking /nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0/bin/dwm-status
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0/bin
patching script interpreter paths in /nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0
checking for references to /build in /nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0...
/nix/store/d9zhhqmwpmkgkmqkajvsbqbw1vlw0hjp-dwm-status-0.4.0
```
