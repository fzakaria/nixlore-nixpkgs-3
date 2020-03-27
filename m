From: "aniketd" <aniketd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Fri, 27 Mar 2020 19:18:10 +0000
Message-ID: <74736.c605234274@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-605234274
X-GitHub-Login: aniketd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @matthewbauer. 
I tried it with combinations of `enabled/disabled` `desktopManager.xterm` and `enabled/disabled` `displayManager.service`, with running `nix-channel --update` before `nixos-install`, but the result is still the same, unfortunately.
