From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssdp: 1.0.1 -> 1.0.2
Date: Fri, 09 Mar 2018 00:44:46 +0000
Message-ID: <36587.c371675271@nixpkgs.nixlore.dev>
In-Reply-To: <36587@nixpkgs.nixlore.dev>
References: <36587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36587#issuecomment-371675271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36587&attempt_id=9c20e4b9-4626-4a16-9d33-eb393921fbff)

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2/share/gtk-doc
rmdir: failed to remove '/nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2
shrinking /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2/lib/libgssdp-1.0.so.3.0.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2/lib
patching script interpreter paths in /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2
checking for references to /build in /nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2...
/nix/store/sdvl2agmab530d1vlv82jwy3zv3rfmfk-gssdp-1.0.2
```
