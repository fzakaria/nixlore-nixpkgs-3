From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.7.2 -> 0.8.0
Date: Tue, 27 Feb 2018 06:29:40 +0000
Message-ID: <35819.c368761861@nixpkgs.nixlore.dev>
In-Reply-To: <35819@nixpkgs.nixlore.dev>
References: <35819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35819#issuecomment-368761861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35819&attempt_id=45468f57-89c2-4cd3-b958-a5030b70d2d0)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0/lib 
patching script interpreter paths in /nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/2igrfk1phi4c94rkcrzbm5g1j9iwp3zl-libxkbcommon-0.8.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2igrfk1phi4c94rkcrzbm5g1j9iwp3zl-libxkbcommon-0.8.0-dev/lib 
patching script interpreter paths in /nix/store/2igrfk1phi4c94rkcrzbm5g1j9iwp3zl-libxkbcommon-0.8.0-dev
checking for references to /tmp/nix-build-libxkbcommon-0.8.0.drv-0 in /nix/store/2igrfk1phi4c94rkcrzbm5g1j9iwp3zl-libxkbcommon-0.8.0-dev...
/nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0
```
