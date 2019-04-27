From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/window-managers/i3: write config file to `/etc/i3/config`
Date: Sat, 27 Apr 2019 13:16:56 +0000
Message-ID: <60223.c487285474@nixpkgs.nixlore.dev>
In-Reply-To: <60223@nixpkgs.nixlore.dev>
References: <60223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60223#issuecomment-487285474
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is sthg similar at https://github.com/NixOS/nixpkgs/pull/60319 I believe except he uses mkDefault so that the config can be overriden. This PR might break some configs, thus the addition may be needed ?
