From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Mon, 22 Jan 2018 14:17:50 +0000
Message-ID: <33990.c359435773@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-359435773
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dumb question hopefully, but if I follow @lheckemann instructions, this command:

`nix-env -i -A config.system.build.nixos-install -A config.system.build.nixos-option -A config.system.build.nixos-generate-config -f "<nixos>"`

fails with `attribute system in selection path config.system.build.nixos-install not found`

I just cloned the repo, set the export, setup a mount to get additional space and run the instructions blindly step by step here: https://nixos.wiki/wiki/Install_NixOS_on_Online.Net

I have to say I'm quite disappointed, I'm using nix on my servers so it's easy to rebuild my config when one goes down, but every time I have to do it, maybe once every 6 month, the install process is plagued by a bug like this one and I end up wasting a lot more time instead, this defeats the whole purpose IMO.
