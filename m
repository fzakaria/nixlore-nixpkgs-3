From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.9.1 -> 0.10.1
Date: Fri, 25 May 2018 10:50:18 +0000
Message-ID: <41076.c392016318@nixpkgs.nixlore.dev>
In-Reply-To: <41076@nixpkgs.nixlore.dev>
References: <41076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41076#issuecomment-392016318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41076&attempt_id=2a69dfe2-af15-4520-9b60-473a2bc3d8aa)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/lib/kitty/kitty/glfw-x11.so
shrinking /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/bin/.kitty-wrapped
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/lib  /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/bin
patching script interpreter paths in /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1
/nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1...
/nix/store/q1zmsnm06223kjclc3s06p0kb9ij8r7y-kitty-0.10.1
```
