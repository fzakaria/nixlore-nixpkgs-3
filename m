From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] paths-from-graph.pl: generate the hash of the store path
Date: Wed, 13 Sep 2017 15:57:39 +0000
Message-ID: <29274.c329214057@nixpkgs.nixlore.dev>
In-Reply-To: <29274@nixpkgs.nixlore.dev>
References: <29274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29274#issuecomment-329214057
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally use `nix-store --verify --check-content` to generate hash and size.
