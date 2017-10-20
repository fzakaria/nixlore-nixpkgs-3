From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Fri, 20 Oct 2017 07:23:47 +0000
Message-ID: <30493.c338127150@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-338127150
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Your patch works for me if `services.xserver.enable = true;`. I'm able to login into sway and it works.
Regarding your patch:
1. `package` option is not necessary atm, since there are no sway forks, while there is valuable i3 fork - i3gaps.
2. Would be nice to also add `extraPackages` option https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/services/x11/window-managers/i3.nix#L40 to your patch
