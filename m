From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Wed, 25 Nov 2020 23:31:14 +0000
Message-ID: <76928.c733990484@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-733990484
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did a working one, however, it is hard to maintain (although it was working), and not secure.
You can find the package at [here](https://github.com/LEXUGE/nixos/tree/9ac375970ea78e462587c652e902de4dd3c87cd7/packages), and there is also a [module](https://github.com/LEXUGE/nixos/blob/9ac375970ea78e462587c652e902de4dd3c87cd7/modules/howdy.nix).

Notice that for some laptop, [ir_toggle](https://github.com/LEXUGE/nixos/blob/9ac375970ea78e462587c652e902de4dd3c87cd7/packages/ir_toggle.nix) is also needed, and I also packaged it there.

Hopefully those can be useful.

P.S. I am using thinkpad x1 carbon 7th gen (20R1)
