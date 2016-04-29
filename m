From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 45.0.2 -> 46.0
Date: Fri, 29 Apr 2016 02:20:45 +0000
Message-ID: <15008.c215612630@nixpkgs.nixlore.dev>
In-Reply-To: <15008@nixpkgs.nixlore.dev>
References: <15008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15008#issuecomment-215612630
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source package version 46.0 with GTK+3 enabled also suffers from the problem.

Here is the `configuration.nix` I used to build a VM (nixos-rebuild build-vm).
https://gist.github.com/taku0/c7083962db2972017a243eb67c5d7928
