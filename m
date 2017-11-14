From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Tue, 14 Nov 2017 00:13:49 +0000
Message-ID: <31626.r76294283@nixpkgs.nixlore.dev>
In-Reply-To: <31626@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#pullrequestreview-76294283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/sri8wjxxzdz8m0svwvk16xlq5mxhvy68-source.drv
  /nix/store/yp374lzwx3wp180yjam44cj4wszl4634-cargo-vendor-0.1.12.drv
  /nix/store/hs4b799i53y0y2l8fnqpavviz6b18asq-i3status-rust-0.0.1-vendor.drv
  /nix/store/29r28vyz48s8aprzzplcq4mi58ql6nbn-i3status-rust-0.0.1.drv
these paths will be fetched (2.73 MiB download, 3.13 MiB unpacked):
  /nix/store/gagdi95vrbl1ddjavlcvr19d430ndc14-dbus-1.10.24-dev
  /nix/store/j6rpjn6m6dpg3x3pn3y1lcrrw6qawf69-cargo-vendor-0.1.12-x86_64-apple-darwin.tar.gz
  /nix/store/l49qg8v2zi5dg6aklqaz518ay6jyw9lw-dbus-1.10.24
copying path '/nix/store/l49qg8v2zi5dg6aklqaz518ay6jyw9lw-dbus-1.10.24' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/sri8wjxxzdz8m0svwvk16xlq5mxhvy68-source.drv', but I am a 'x86_64-linux'
```
