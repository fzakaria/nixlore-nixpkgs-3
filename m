From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Sun, 15 Mar 2020 15:50:20 +0000
Message-ID: <75120.c599227777@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-599227777
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce since I switched to 20.03. This happens when launching claws-mail. I am using xfce+i3, and ibus.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.8, NixOS, 20.03beta570.730453919bd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta570.730453919bd, nixos-hardware, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - channels(symphorien): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
