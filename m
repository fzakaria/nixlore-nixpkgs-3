From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echoip: Init at unstable-2018-11-20
Date: Sat, 24 Nov 2018 00:11:19 +0000
Message-ID: <50965.c441331855@nixpkgs.nixlore.dev>
In-Reply-To: <50965@nixpkgs.nixlore.dev>
References: <50965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50965#issuecomment-441331855
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 
- fixed version
- moved to `servers`
- added `index.html` to `out`

Example usage: https://github.com/rvolosatovs/infrastructure/blob/fae0779f897a527a628f5faeca88bcb61df12be4/nixos/echoip.nix#L17
