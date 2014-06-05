From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container --update: Don't overwrite changes to configuration.nix
Date: Thu, 05 Jun 2014 16:24:45 +0000
Message-ID: <2834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2834
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual states that you can edit the `configuration.nix` of an imperatively created container from the host system. Running `nixos-container update <name>` is supposed to rebuild the container with this file (according to the manual).

On my system, editing the `configuration.nix` and then running the above command will reset the file to its previous state.

I'd really like this to get fixed - editing the configuration from the host-side is a pretty nice and convenient feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2834
