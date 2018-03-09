From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 15:31:33 +0000
Message-ID: <36657.c371845904@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371845904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=17513026-3c9e-4c9f-aa4b-2fa41c256f8c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11
shrinking /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11/lib/libpulse.so.0
shrinking /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11/lib/libpulse-simple.so.0
shrinking /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11/lib/libpulse-mainloop-glib.so.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11/lib
patching script interpreter paths in /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11
checking for references to /build in /nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11...
/nix/store/yabxv1kl4m3zm7h430jqdfsmlwjh7csg-libcardiacarrest-11.0-6
/nix/store/rmj4dhsb2l91709wqkdl0f9456b0bcvr-libpressureaudio-0.1.11
```
