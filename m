From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.20.1 -> 1.21.0
Date: Mon, 14 May 2018 08:22:56 +0000
Message-ID: <40478.c388735874@nixpkgs.nixlore.dev>
In-Reply-To: <40478@nixpkgs.nixlore.dev>
References: <40478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40478#issuecomment-388735874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40478&attempt_id=0f0e42cf-5d58-4cba-ae93-fc7e0716afc4)

Attempted: mate.mate-panel

Partial log (click to expand)
```
shrinking /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/lib/libmate-panel-applet-4.so.1.0.1
shrinking /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/bin/.mate-panel-wrapped
shrinking /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/bin/.mate-desktop-item-edit-wrapped
shrinking /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/bin/.mate-panel-test-applets-wrapped
gzipping man pages under /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/lib  /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/libexec  /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0/bin
patching script interpreter paths in /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0
checking for references to /build in /nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0...
/nix/store/vs0gczs866i3jjdia85kspljw2d6q50q-mate-panel-1.21.0
```
