From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 4.0 -> 4.0.2
Date: Tue, 19 Jun 2018 06:22:43 +0000
Message-ID: <42206.c398287642@nixpkgs.nixlore.dev>
In-Reply-To: <42206@nixpkgs.nixlore.dev>
References: <42206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42206#issuecomment-398287642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42206&attempt_id=45475f68-97cd-4b17-a338-58b81616017d)

Attempted: swiften

Partial log (click to expand)
```
scons: done building targets.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2
shrinking /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2/bin/swiften-config
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2/lib  /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2/bin
patching script interpreter paths in /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2
checking for references to /build in /nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2...
/nix/store/giapk5vvj3v1m2kasfv2kp4szzq7d94g-swiften-4.0.2
```
