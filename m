From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura-with-plugins fails: mupdfthird not found
Date: Fri, 09 Nov 2018 10:42:32 +0000
Message-ID: <50001.c437321271@nixpkgs.nixlore.dev>
In-Reply-To: <50001@nixpkgs.nixlore.dev>
References: <50001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50001#issuecomment-437321271
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known problem, fix present in `master`.

Seems to have landed on Wednesday, while the channel has last upsdated on Thursday to a Tuesday's revision. nixos-unstable-small is fresh enough, though (but some large GUI things might still be in process of building on Hydra).
