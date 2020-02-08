From: "mokulus" <mokulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: 6.0 -> 6.6
Date: Sat, 08 Feb 2020 11:04:10 +0000
Message-ID: <74184.c583726458@nixpkgs.nixlore.dev>
In-Reply-To: <74184@nixpkgs.nixlore.dev>
References: <74184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74184#issuecomment-583726458
X-GitHub-Login: mokulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it with 
`sudo nix-build -A doas https://github.com/r-ryantm/nixpkgs/archive/6f76b94ef1971050df368d94796ffb36e567a63e.tar.gz`
, but I cannot use it because of the error:
`doas: not installed setuid`.

I think it's worth to add to docs that you need to add `doas` to `security.wrappers`
