From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.30 -> 0.9.35
Date: Wed, 28 Feb 2018 18:12:50 +0000
Message-ID: <36052.c369330716@nixpkgs.nixlore.dev>
In-Reply-To: <36052@nixpkgs.nixlore.dev>
References: <36052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36052#issuecomment-369330716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36052&attempt_id=0393b61f-3cbe-4891-a0c0-9f72914ae5cf)

Partial log (click to expand)
```
'install' finished successfully (3.284s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35
shrinking /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35/lib/libtevent.so.0.9.35
shrinking /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35/lib/python2.7/site-packages/_tevent.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35/lib
patching script interpreter paths in /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35
checking for references to /build in /nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35...
/nix/store/iv6l51hcmdhvmwhk3755masz1lcqf7m9-tevent-0.9.35
```
