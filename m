From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: init at 0.9.1
Date: Tue, 24 Apr 2018 09:45:12 +0000
Message-ID: <38806.c383871163@nixpkgs.nixlore.dev>
In-Reply-To: <38806@nixpkgs.nixlore.dev>
References: <38806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38806#issuecomment-383871163
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38806&attempt_id=bf2ba9c1-db8b-46e3-bdd7-15f9fabaf16c)

Attempted: dragonfly-reverb

Partial log (click to expand)
```
Writing DragonflyReverb_ui.ttl... done!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1
shrinking /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_dsp.so
shrinking /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1/lib/lv2/DragonflyReverb.lv2/DragonflyReverb_ui.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1/lib
patching script interpreter paths in /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1
checking for references to /build in /nix/store/xrcsmrvc26hcggdgdjj76r54hzcf0max-dragonfly-reverb-0.9.1...
```
