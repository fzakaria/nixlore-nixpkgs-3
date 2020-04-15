From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 15 Apr 2020 09:25:16 +0000
Message-ID: <84189.c613925654@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613925654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be possible to add yarn support to node2nix as well. https://github.com/svanderburg/node2nix/pull/28 If one locks the version like here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages-v10.json#L161 than resolving dependencies should not change, since yarn's version resolver is reproducible.
