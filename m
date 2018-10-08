From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FIL-plugins: init at 0.3.0
Date: Mon, 08 Oct 2018 18:38:54 +0000
Message-ID: <47889.c427938168@nixpkgs.nixlore.dev>
In-Reply-To: <47889@nixpkgs.nixlore.dev>
References: <47889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47889#issuecomment-427938168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47889&attempt_id=cd975b11-2d33-4150-9b20-9506cca71349)

Attempted: FIL-plugins

Partial log (click to expand)
```
install flags: SHELL=/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash install
cp  *.so /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0/lib/ladspa
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0
shrinking /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0/lib/ladspa/filters.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0/lib
patching script interpreter paths in /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0
checking for references to /build in /nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0...
/nix/store/c1f6plvnkl1d4dcixcymjgq03h475264-FIL-plugins-0.3.0
```
