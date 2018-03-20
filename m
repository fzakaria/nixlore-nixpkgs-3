From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gst-python: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:40:45 +0000
Message-ID: <37435.c374567171@nixpkgs.nixlore.dev>
In-Reply-To: <37435@nixpkgs.nixlore.dev>
References: <37435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37435#issuecomment-374567171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37435&attempt_id=e7538028-6917-4265-86bc-870d6caf00dd)

Attempted: python27Packages.gst-python

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4
shrinking /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4/lib/gstreamer-1.0/libgstpythonplugin.so
shrinking /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4/lib/python2.7/site-packages/gi/overrides/_gi_gst.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4/lib
patching script interpreter paths in /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4
checking for references to /build in /nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4...
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
/nix/store/zkfya2hf46l42am7qzdx5gi0winjic74-gst-python-1.12.4
```
