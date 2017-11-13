From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Mon, 13 Nov 2017 23:50:45 +0000
Message-ID: <31626.r76290205@nixpkgs.nixlore.dev>
In-Reply-To: <31626@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#pullrequestreview-76290205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/yp374lzwx3wp180yjam44cj4wszl4634-cargo-vendor-0.1.12.drv
  /nix/store/hs4b799i53y0y2l8fnqpavviz6b18asq-i3status-rust-0.0.1-vendor.drv
  /nix/store/29r28vyz48s8aprzzplcq4mi58ql6nbn-i3status-rust-0.0.1.drv
these paths will be fetched (2.84 MiB download, 3.45 MiB unpacked):
  /nix/store/gagdi95vrbl1ddjavlcvr19d430ndc14-dbus-1.10.24-dev
  /nix/store/j6rpjn6m6dpg3x3pn3y1lcrrw6qawf69-cargo-vendor-0.1.12-x86_64-apple-darwin.tar.gz
  /nix/store/l49qg8v2zi5dg6aklqaz518ay6jyw9lw-dbus-1.10.24
  /nix/store/r5j5xdxafbp2ciyx4pmza71mg42gxjrh-dbus-1.10.24-lib
copying path '/nix/store/r5j5xdxafbp2ciyx4pmza71mg42gxjrh-dbus-1.10.24-lib' from 'https://cache.nixos.org'...
error: derivation '/nix/store/sri8wjxxzdz8m0svwvk16xlq5mxhvy68-source.drv' requested impure path '/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation', but it was not in allowed-impure-host-deps
```
