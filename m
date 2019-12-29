From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: log multiple nix channels, fix nix path.
Date: Sun, 29 Dec 2019 12:12:12 +0000
Message-ID: <76585.c569499701@nixpkgs.nixlore.dev>
In-Reply-To: <76585@nixpkgs.nixlore.dev>
References: <76585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76585#issuecomment-569499701
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `git` to the `PATH` of this unit for my servers, since some things seem to really want it, notably `stackToNix` derivations. I'm not sure that would be welcome here. What do you think?
