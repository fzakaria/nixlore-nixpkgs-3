From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Thu, 12 Jun 2014 22:15:08 +0000
Message-ID: <2278.c45954935@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-45954935
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still something wrong:

```
$ nix-build -A sweethome3d.furniture-editor
error: cannot coerce a set to a string, at /home/bfo/nixpkgs/pkgs/applications/misc/sweethome3d/editors.nix:17:12
(use `--show-trace' to show detailed location information)

$ nix-build -A sweethome3d.textures-editor
error: cannot coerce a set to a string, at /home/bfo/nixpkgs/pkgs/applications/misc/sweethome3d/editors.nix:17:12
(use `--show-trace' to show detailed location information)
```
