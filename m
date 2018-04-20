From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.2 -> 2.11.4
Date: Fri, 20 Apr 2018 12:53:25 +0000
Message-ID: <39239.c383086318@nixpkgs.nixlore.dev>
In-Reply-To: <39239@nixpkgs.nixlore.dev>
References: <39239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39239#issuecomment-383086318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39239&attempt_id=c1a01857-a483-45eb-b794-91d4e0b60bc4)

Attempted: gqrx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4
shrinking /nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4/bin/gqrx
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4/bin
patching script interpreter paths in /nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4
checking for references to /build in /nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/h9s3gvhmfwr51drz23zy3smfrkvlxv35-gqrx-2.11.4
```
