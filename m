From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Thu, 15 Feb 2018 06:40:25 +0000
Message-ID: <32659.c365838667@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365838667
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pallavagarwal07 Maybe check out this? https://nixos.org/nix/manual/#binary-cache-format-and-operation

It says how binary caches work. I think you can just download the `.narinfo` and the corresponding archive and put them together or something...
