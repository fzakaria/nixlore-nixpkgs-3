From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Sat, 07 Jul 2018 16:35:44 +0000
Message-ID: <43083.c403227489@nixpkgs.nixlore.dev>
In-Reply-To: <43083@nixpkgs.nixlore.dev>
References: <43083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083#issuecomment-403227489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43083&attempt_id=8f4b7771-5fc5-4b2a-b652-b33a838713e3)

Attempted: python2.pkgs.sounddevice, python3.pkgs.sounddevice

Partial log (click to expand)
```
Successfully installed sounddevice-0.3.11
/build/sounddevice-0.3.11
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1dbj9nasy4bm10clj2cl3hyi4znyrzvq-python3.6-sounddevice-0.3.11
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dbj9nasy4bm10clj2cl3hyi4znyrzvq-python3.6-sounddevice-0.3.11/lib
patching script interpreter paths in /nix/store/1dbj9nasy4bm10clj2cl3hyi4znyrzvq-python3.6-sounddevice-0.3.11
checking for references to /build in /nix/store/1dbj9nasy4bm10clj2cl3hyi4znyrzvq-python3.6-sounddevice-0.3.11...
/nix/store/5rmy5rlcjiv1v5fsw13wb1lc2pzn6q54-python2.7-sounddevice-0.3.11
/nix/store/1dbj9nasy4bm10clj2cl3hyi4znyrzvq-python3.6-sounddevice-0.3.11
```
