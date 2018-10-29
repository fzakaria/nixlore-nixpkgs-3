From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-12 -> 7.0.8-14
Date: Mon, 29 Oct 2018 15:13:04 +0000
Message-ID: <49298.c433948593@nixpkgs.nixlore.dev>
In-Reply-To: <49298@nixpkgs.nixlore.dev>
References: <49298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49298#issuecomment-433948593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49298&attempt_id=3a9655c8-33a1-4427-be38-cc3b2bc21f6a)

Attempted: imagemagick7_light, imagemagick7Big, vapoursynth

Partial log (click to expand)
```
shrinking /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44/lib/libvapoursynth-script.so.0.0.0
shrinking /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44/lib/python3.6/site-packages/vapoursynth.so
shrinking /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44/lib/libvapoursynth.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44/lib  /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44/bin
patching script interpreter paths in /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44
checking for references to /build in /nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44...
/nix/store/47syfi3ad5xmfpshnql21pm82xdxvl7y-imagemagick-7.0.8-14
/nix/store/46whwlsibhxg9liapi5inp1cbarlk6w6-imagemagick-7.0.8-14
/nix/store/rzyj4pvydnvrlia9lw5ppkp24vcmnl86-vapoursynth-R44
```
