From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge nixpkgs-channels repo into nixpkgs
Date: Wed, 16 Oct 2019 16:12:54 +0000
Message-ID: <71176.c542778091@nixpkgs.nixlore.dev>
In-Reply-To: <71176@nixpkgs.nixlore.dev>
References: <71176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71176#issuecomment-542778091
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think GitHub lets you merge two repos so that `NixOS/nixpkgs-channels` redirects to `NixOS/nixpkgs` and old references to `NixOS/nixpkgs-channels` would continue to work (provided we also include the old branches in NixOS/nixpkgs).

EDIT: this may just apply to renamed repos
