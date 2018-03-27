From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: kmsxx: build with gcc6
Date: Tue, 27 Mar 2018 21:38:23 +0000
Message-ID: <37939.c376684431@nixpkgs.nixlore.dev>
In-Reply-To: <37939@nixpkgs.nixlore.dev>
References: <37939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37939#issuecomment-376684431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37939&attempt_id=8ba2c312-e355-454d-8f20-9e4524ce266f)

Attempted: kmsxx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10
shrinking /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/lib  /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10
checking for references to /build in /nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10...
/nix/store/vmb4zl7f5csmqlvgpnfk1rdh8hbc6g4l-kmsxx-2017-10-10
```
