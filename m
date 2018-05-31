From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: fix mkdir command
Date: Thu, 31 May 2018 06:51:55 +0000
Message-ID: <41274.c393427002@nixpkgs.nixlore.dev>
In-Reply-To: <41274@nixpkgs.nixlore.dev>
References: <41274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41274#issuecomment-393427002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41274&attempt_id=5f504ac9-a21f-4615-b466-1fd779ded80c)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0
shrinking /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0/bin/openshift
shrinking /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0/bin/oc
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0
checking for references to /build in /nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0...
/nix/store/sznbw8px6zcb0nya2l4nnrw01661jdg3-openshift-origin-3.9.0
```
