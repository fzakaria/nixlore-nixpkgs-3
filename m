From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ofborg eval
Date: Sun, 11 Aug 2019 22:53:29 +0000
Message-ID: <66495.c520267984@nixpkgs.nixlore.dev>
In-Reply-To: <66495@nixpkgs.nixlore.dev>
References: <66495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66495#issuecomment-520267984
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that hackage2nix version 2.14.4 [was used](https://github.com/NixOS/nixpkgs/pull/66468/commits/44afe302454b4699ac056d7e68b861c6656fea43), not master (which I thought @peti used), so another manual fix like https://github.com/NixOS/nixpkgs/pull/65487 is needed
