From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gst-python: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:38:27 +0000
Message-ID: <37435.c374566610@nixpkgs.nixlore.dev>
In-Reply-To: <37435@nixpkgs.nixlore.dev>
References: <37435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37435#issuecomment-374566610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37435&attempt_id=64e4d3bb-fdee-4203-a01c-5ec0c768152d)

Attempted: python27Packages.gst-python

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4
shrinking /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4/lib/python2.7/site-packages/gi/overrides/_gi_gst.so
shrinking /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4/lib/gstreamer-1.0/libgstpythonplugin.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4/lib
patching script interpreter paths in /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4
checking for references to /tmp/nix-build-gst-python-1.12.4.drv-0 in /nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4...
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
/nix/store/3x2138d54gcii12i7rnhk8j2srggjm9j-gst-python-1.12.4
```
