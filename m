From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Sat, 07 Jul 2018 16:35:43 +0000
Message-ID: <43083.c403227487@nixpkgs.nixlore.dev>
In-Reply-To: <43083@nixpkgs.nixlore.dev>
References: <43083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083#issuecomment-403227487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43083&attempt_id=8e44700d-c331-4fd5-bb96-359388d1903b)

Attempted: python2.pkgs.sounddevice, python3.pkgs.sounddevice

Partial log (click to expand)
```
Successfully installed sounddevice-0.3.11
/build/sounddevice-0.3.11
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s9ha5xhnh6q2g5vxxp6ckwg1m3wqxz1d-python3.6-sounddevice-0.3.11
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9ha5xhnh6q2g5vxxp6ckwg1m3wqxz1d-python3.6-sounddevice-0.3.11/lib
patching script interpreter paths in /nix/store/s9ha5xhnh6q2g5vxxp6ckwg1m3wqxz1d-python3.6-sounddevice-0.3.11
checking for references to /build in /nix/store/s9ha5xhnh6q2g5vxxp6ckwg1m3wqxz1d-python3.6-sounddevice-0.3.11...
/nix/store/sckha760amhjznr3lvdhbvi9kqmp9nkq-python2.7-sounddevice-0.3.11
/nix/store/s9ha5xhnh6q2g5vxxp6ckwg1m3wqxz1d-python3.6-sounddevice-0.3.11
```
