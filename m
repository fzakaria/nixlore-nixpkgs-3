From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.1.8 -> 1.1.9
Date: Thu, 15 Mar 2018 06:59:34 +0000
Message-ID: <37073.c373280375@nixpkgs.nixlore.dev>
In-Reply-To: <37073@nixpkgs.nixlore.dev>
References: <37073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37073#issuecomment-373280375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37073&attempt_id=cc546694-34a3-402b-9931-3cc2f729f156)

Attempted: packagekit

Partial log (click to expand)
```
shrinking /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/lib/packagekit-backend/libpk_backend_test_fail.so
shrinking /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/lib/packagekit-backend/libpk_backend_test_nop.so
shrinking /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/lib/libpackagekit-glib2.so.18.1.3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/lib  /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/libexec  /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/bin
patching script interpreter paths in /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9
/nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/share/PackageKit/helpers/test_spawn/search-name.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9/share/PackageKit/pk-upgrade-distro.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9...
/nix/store/ck5y3jhbxsjfzn9v1bdknwc66s26i1mf-packagekit-1.1.9
```
