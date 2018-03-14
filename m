From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clutter-gst: 3.0.24 -> 3.0.26
Date: Wed, 14 Mar 2018 09:08:26 +0000
Message-ID: <36970.c372951264@nixpkgs.nixlore.dev>
In-Reply-To: <36970@nixpkgs.nixlore.dev>
References: <36970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36970#issuecomment-372951264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36970&attempt_id=b023bb75-41ba-42f4-88dc-6722b742aaff)

Attempted: clutter-gst

Partial log (click to expand)
```
Removing /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26/share/gtk-doc
rmdir: failed to remove '/nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26
shrinking /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26/lib/libclutter-gst-3.0.so.0.26.0
shrinking /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26/lib/gstreamer-1.0/libcluttergst3.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26/lib 
patching script interpreter paths in /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26
checking for references to /tmp/nix-build-clutter-gst-3.0.26.drv-0 in /nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26...
/nix/store/3x1gsqxcrbyiq3jncz9k8dfa8bi0bamf-clutter-gst-3.0.26
```
