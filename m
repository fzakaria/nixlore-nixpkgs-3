From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.28 -> 1.32
Date: Fri, 31 Aug 2018 08:37:13 +0000
Message-ID: <45850.c417594762@nixpkgs.nixlore.dev>
In-Reply-To: <45850@nixpkgs.nixlore.dev>
References: <45850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45850#issuecomment-417594762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45850&attempt_id=a9d2192c-f4cd-4db9-bc23-621c67c75321)

Attempted: libgpgerror

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3va5rgppcqnhp7j0lhki51nr75xzca38-libgpg-error-1.32
gzipping man pages under /nix/store/rj14hd7b9ivn2vphjz0p0igxcipjvmbh-libgpg-error-1.32-dev/share/man/
strip is /nix/store/v70c180dagihxqgs2na1iw99ly64syia-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rj14hd7b9ivn2vphjz0p0igxcipjvmbh-libgpg-error-1.32-dev/bin
patching script interpreter paths in /nix/store/rj14hd7b9ivn2vphjz0p0igxcipjvmbh-libgpg-error-1.32-dev
/nix/store/rj14hd7b9ivn2vphjz0p0igxcipjvmbh-libgpg-error-1.32-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/abq13ify4k6vr5byyq6dgqwzzqxk56pd-bash-4.4-p23/bin/sh"
/nix/store/rj14hd7b9ivn2vphjz0p0igxcipjvmbh-libgpg-error-1.32-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/abq13ify4k6vr5byyq6dgqwzzqxk56pd-bash-4.4-p23/bin/sh"
strip is /nix/store/v70c180dagihxqgs2na1iw99ly64syia-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/1phslj82iw2d4a130xf7ainjqfca4g3b-libgpg-error-1.32-info
/nix/store/3va5rgppcqnhp7j0lhki51nr75xzca38-libgpg-error-1.32
```
