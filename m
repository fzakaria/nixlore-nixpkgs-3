From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux: enable support for iGVT-g VGPU
Date: Sat, 19 May 2018 02:55:35 +0000
Message-ID: <40242.c390373531@nixpkgs.nixlore.dev>
In-Reply-To: <40242@nixpkgs.nixlore.dev>
References: <40242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40242#issuecomment-390373531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40242&attempt_id=5263d095-98d5-49eb-ac5d-482d35de6d75)

Attempted: phodav, spice-gtk

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hzb65ph6iygrw5lbamb1lz37bvc98d2d-spice-gtk-0.34/lib  /nix/store/hzb65ph6iygrw5lbamb1lz37bvc98d2d-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/hzb65ph6iygrw5lbamb1lz37bvc98d2d-spice-gtk-0.34
checking for references to /build in /nix/store/hzb65ph6iygrw5lbamb1lz37bvc98d2d-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/g4dnacpik2l7jh4n09vq4rnv3j6j2lch-spice-gtk-0.34-dev
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4dnacpik2l7jh4n09vq4rnv3j6j2lch-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/g4dnacpik2l7jh4n09vq4rnv3j6j2lch-spice-gtk-0.34-dev
checking for references to /build in /nix/store/g4dnacpik2l7jh4n09vq4rnv3j6j2lch-spice-gtk-0.34-dev...
/nix/store/dkly9bmdin0fv9flgwd0lg41qzvqnw4v-phodav-2.2
/nix/store/hzb65ph6iygrw5lbamb1lz37bvc98d2d-spice-gtk-0.34
```
