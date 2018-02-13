From: "pallavagarwal07" <pallavagarwal07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Tue, 13 Feb 2018 13:50:11 +0000
Message-ID: <32659.c365271877@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365271877
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 
Then is there a preferable (faster) way to clone cache.nixos.org?
If I know the paths from the file store-paths.xz, can I determine which files I need to download (and thus write my own scripts instead of relying on `nix copy`?)
