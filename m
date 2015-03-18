From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 18 Mar 2015 11:01:09 +0000
Message-ID: <3594.c82898773@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82898773
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker I've pushed a fix for `nodePackages` in e61f23d89fbc143a64bba2fa807dac4ac4a883f6

I can successfully run `/nix/store/kdfywafkcyhnws66i06va6vn83xihzmi-hydra-0.1pre1234-abcdef/bin/hydra-eval-jobs /home/ielectric/dev/nixpkgs/nixos/release-combined.nix >/dev/null` using 6.5GB of ram now.
