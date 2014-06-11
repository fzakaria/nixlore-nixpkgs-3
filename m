From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Wed, 11 Jun 2014 22:08:13 +0000
Message-ID: <2278.c45806640@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-45806640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still works for me.

Btw, small typo (H -> h) must be corrected to build the addons:

```
$ nix-build -A sweethome3d.furniture-editor
error: undefined variable `sweetHome3d' at /home/bfo/nixpkgs/pkgs/top-level/all-packages.nix:9406:56
(use `--show-trace' to show detailed location information)

$ nix-build -A sweethome3d.textures-editor
error: undefined variable `sweetHome3d' at /home/bfo/nixpkgs/pkgs/top-level/all-packages.nix:9406:56
(use `--show-trace' to show detailed location information)
```

Or are we you going to merge your version, @vcunat?
