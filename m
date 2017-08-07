From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Idea: separate directory for each node package instead of using single `node-packages.nix`
Date: Mon, 07 Aug 2017 13:48:15 +0000
Message-ID: <28009.c320668336@nixpkgs.nixlore.dev>
In-Reply-To: <28009@nixpkgs.nixlore.dev>
References: <28009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28009#issuecomment-320668336
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look at the diffs of the PR's you refer to I see more than just adding a single package. Many packages are updated as well and that makes sense: generated package sets should be regenerated regularly to gain the maintenance updates.
