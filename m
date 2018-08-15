From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mattermost-api: skip check
Date: Wed, 15 Aug 2018 08:15:52 +0000
Message-ID: <45053.c413126864@nixpkgs.nixlore.dev>
In-Reply-To: <45053@nixpkgs.nixlore.dev>
References: <45053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45053#issuecomment-413126864
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this fix should go in`configuration-nix.nix` which is for "overrides which are needed because of Nix. "
