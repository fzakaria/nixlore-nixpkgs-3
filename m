From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Tue, 17 Jul 2018 17:54:33 +0000
Message-ID: <43670.c405670317@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#issuecomment-405670317
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I kind of like just putting it in release.nix now that I think about it.

I think there is definitely a case to be made for including these into ```nix-env -qa``` - I just thought this would be worth proposing after seeing the dramatic savings in ```nix-env -qa```.
