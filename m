From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] numix-icon-theme-circle,numix-icon-theme-square: 17-12-25 -> 18-02-16, build GTK icon cache
Date: Sun, 04 Mar 2018 11:06:16 +0000
Message-ID: <36284.c370220210@nixpkgs.nixlore.dev>
In-Reply-To: <36284@nixpkgs.nixlore.dev>
References: <36284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36284#issuecomment-370220210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36284&attempt_id=4020bfdf-2511-4a20-aea6-41f7b1563276)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lgf2c5d0fwkbz0b69gdzb7dj1kycchzz-numix-icon-theme-circle-18-02-16
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lgf2c5d0fwkbz0b69gdzb7dj1kycchzz-numix-icon-theme-circle-18-02-16
checking for references to /tmp/nix-build-numix-icon-theme-circle-18-02-16.drv-0 in /nix/store/lgf2c5d0fwkbz0b69gdzb7dj1kycchzz-numix-icon-theme-circle-18-02-16...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/lgf2c5d0fwkbz0b69gdzb7dj1kycchzz-numix-icon-theme-circle-18-02-16
/nix/store/c2bwag8njnzvqizmgln3rn5w8baf8s4z-numix-icon-theme-square-18-02-16
```
