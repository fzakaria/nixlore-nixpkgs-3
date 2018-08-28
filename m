From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix range assertions on 32 bit Nix
Date: Tue, 28 Aug 2018 23:27:42 +0000
Message-ID: <45722.c416772940@nixpkgs.nixlore.dev>
In-Reply-To: <45722@nixpkgs.nixlore.dev>
References: <45722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45722#issuecomment-416772940
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Nitpick: When the lower bound was 1 before, you should `(assertMinimum 1)` not 0. 
Just to keep the behavior unchanged.
