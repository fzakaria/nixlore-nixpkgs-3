From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix AppArmor profile to include keyutils
Date: Sat, 01 Sep 2018 11:15:07 +0000
Message-ID: <45875.c417852267@nixpkgs.nixlore.dev>
In-Reply-To: <45875@nixpkgs.nixlore.dev>
References: <45875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45875#issuecomment-417852267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this needs also a backport? I am not a fan of maintaining this apparmor profile because it is likely to break whenever downstream dependency changes. I would actually suggest to remove it or at least whitelist the nix store
