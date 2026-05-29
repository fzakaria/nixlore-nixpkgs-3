From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 17:18:42 +0000
Message-ID: <519313.rc3325890987@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.11464ecf7dc7@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.11464ecf7dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325890987
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260529171842.urX5frH726LPqCtytWXiRRW9o3NeHMbNobxba2zR_mw@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/binaries.nix b/pkgs/os-specific/linux/nvidia-x11/binaries.nix

This file could use a better name, maybe `binaries.nix` or something.
