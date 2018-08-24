From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.40 -> 6.0.42
Date: Fri, 24 Aug 2018 06:24:31 +0000
Message-ID: <45545.c415663729@nixpkgs.nixlore.dev>
In-Reply-To: <45545@nixpkgs.nixlore.dev>
References: <45545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45545#issuecomment-415663729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45545&attempt_id=6870b340-823b-4bc4-9739-a15cd4c7fa79)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42
shrinking /nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42/bin/praat
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42/bin
patching script interpreter paths in /nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42
checking for references to /build in /nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42...
/nix/store/rnbaknaffm980mqs0f57kmcbvcg5n2gv-praat-6.0.42
```
