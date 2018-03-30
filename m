From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: 3.6.4 -> 3.6.5
Date: Fri, 30 Mar 2018 06:44:34 +0000
Message-ID: <38108.c377459124@nixpkgs.nixlore.dev>
In-Reply-To: <38108@nixpkgs.nixlore.dev>
References: <38108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38108#issuecomment-377459124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38108&attempt_id=e6d81245-7920-4fb8-b4ac-ccabe454ba22)

Attempted: python3

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/lib  /nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/bin
patching script interpreter paths in /nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5
/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/lib/python3.6/config-3.6m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5...
wrong ELF type
/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5
```
