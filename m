From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix range assertions on 32 bit Nix
Date: Tue, 28 Aug 2018 22:54:35 +0000
Message-ID: <45722.r150347537@nixpkgs.nixlore.dev>
In-Reply-To: <45722@nixpkgs.nixlore.dev>
References: <45722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45722#pullrequestreview-150347537
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Keep checking ranges but choose the upper bound depending on the platform.
