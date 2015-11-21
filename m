From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change the preset networking.hostId to use `mkDefault` so it can be easily changed by the user later.
Date: Sat, 21 Nov 2015 18:28:49 +0000
Message-ID: <11185.c158670691@nixpkgs.nixlore.dev>
In-Reply-To: <11185@nixpkgs.nixlore.dev>
References: <11185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11185#issuecomment-158670691
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have a few manual pages which are using the new style of writing documentation, such as postgres [1] and nixos path [2].

The idea would be to add a file named `zfs.xml` [3] next to the module `zfs.nix` and to include this documentation next to luks encryption [4] of the file system.

Feel free to open a new issue for that.

[1] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.xml
[2] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixos.xml (see also https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixos.nix#L78-L79)
[3] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/zfs.nix
[4] https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/file-systems.xml
