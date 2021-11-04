From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux server exits when display-manager.service restarts
Date: Thu, 04 Nov 2021 12:35:02 +0000
Message-ID: <26687.c960818369@nixpkgs.nixlore.dev>
In-Reply-To: <26687@nixpkgs.nixlore.dev>
References: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687#issuecomment-960818369
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least on my machine, this issue is fixed:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.git.876ef4adf67 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.05, nixos-21.05.3972.e3699f9a4be, nur-gerschtli, unstable-21.11pre326545.9303cc04458"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
