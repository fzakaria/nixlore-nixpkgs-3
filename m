From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Sun, 18 Oct 2020 15:53:10 +0000
Message-ID: <46541.c711246648@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-711246648
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SnVIZQ do you have `services.lvm.boot.thin.enable` ([from here](https://github.com/NixOS/nixpkgs/blob/c6fa7bbd61738c3cca99a169c3088361733a256e/nixos/modules/tasks/lvm.nix#L20)) set in your system configuration?
