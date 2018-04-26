From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.containers: make available for Coq 8.8
Date: Thu, 26 Apr 2018 18:12:43 +0000
Message-ID: <39469.c384737867@nixpkgs.nixlore.dev>
In-Reply-To: <39469@nixpkgs.nixlore.dev>
References: <39469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39469#issuecomment-384737867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39469&attempt_id=0df70608-5507-4ce4-a0a6-42eb8852f368)

Attempted: coqPackages_8_8.contribs.containers

Partial log (click to expand)
```
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d56w2qhwx8mg5ql14b53y4vfwxf7x3xs-coq8.8-containers-20180330
shrinking /nix/store/d56w2qhwx8mg5ql14b53y4vfwxf7x3xs-coq8.8-containers-20180330/lib/coq/8.8/user-contrib/Containers/containers_plugin.cmxs
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d56w2qhwx8mg5ql14b53y4vfwxf7x3xs-coq8.8-containers-20180330/lib
patching script interpreter paths in /nix/store/d56w2qhwx8mg5ql14b53y4vfwxf7x3xs-coq8.8-containers-20180330
checking for references to /build in /nix/store/d56w2qhwx8mg5ql14b53y4vfwxf7x3xs-coq8.8-containers-20180330...
```
