From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Fri, 12 Apr 2019 19:56:22 +0000
Message-ID: <59372.c482702719@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-482702719
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you then go through all the `update.sh` files and remove the git commands? :)
I like this, I've been trying to streamline the update process for packages I am interested in.
We should probably also have the ability to attach derivations to be built and tests to be run as part of the updating process. And revert any changes if the builds/tests fail (or maybe it can already do that and I am using it wrong :D).
