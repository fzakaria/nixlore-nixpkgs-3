From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feature request] add a function to generate hydra channels to releaseTools
Date: Fri, 29 Jul 2016 04:11:34 +0000
Message-ID: <17356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17356
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra got support for channels with nixos/hydra#211.

Generating channels is undocumented for the moment, but there is an example in https://github.com/openlab-aux/vuizvui/blob/master/release.nix#L103.

the [`mkChannel`](https://github.com/openlab-aux/vuizvui/blob/b74835bcb966af7956e33471a8d97e9c54d451bb/pkgs/build-support/channel.nix) function look useful, and having something similar in nixpkgs would help for custom hydra setups.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17356
