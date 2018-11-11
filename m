From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 11 Nov 2018 19:07:26 +0000
Message-ID: <47059.c437695899@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-437695899
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should hopefully fix the mutter issue.

About the `nautilus-python`, we probably need something like https://github.com/NixOS/nixpkgs/blob/1de9c8a023a4000e250e07f18d42b900c6db6cf8/pkgs/desktops/gnome-3/core/nautilus/extension_dir.patch and https://github.com/NixOS/nixpkgs/blob/af7c57232be7bfdc549cde5242a62eda052d39b4/nixos/modules/services/x11/desktop-managers/gnome3.nix#L163 for https://gitlab.gnome.org/GNOME/nautilus-python/blob/44224fac32d2d5284956b55ecd884fdfcb1bec4e/src/nautilus-python.c#L243
