From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scite: 3.7.5 -> 4.0.5
Date: Fri, 01 Jun 2018 10:25:16 +0000
Message-ID: <41345.c393840030@nixpkgs.nixlore.dev>
In-Reply-To: <41345@nixpkgs.nixlore.dev>
References: <41345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41345#issuecomment-393840030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41345&attempt_id=b9f5a737-542a-47e8-99a7-eb11dac17d7c)

Attempted: scite

Partial log (click to expand)
```
install -m 644 ./Sci48M.png /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5//share/pixmaps/Sci48M.png
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5
shrinking /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5/bin/SciTE
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5/bin
patching script interpreter paths in /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5
checking for references to /build in /nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5...
/nix/store/bkcvs5905i6yvvjn4x443k8ly97287bm-scite-4.0.5
```
