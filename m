From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Wed, 12 Dec 2018 15:11:38 +0000
Message-ID: <51872.c446621707@nixpkgs.nixlore.dev>
In-Reply-To: <51872@nixpkgs.nixlore.dev>
References: <51872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51872#issuecomment-446621707
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik derivations don't always live on disk, sometimes they are only in the nix database. Does nix show-derivation still work ?
In any case, you can probably download the .drv from the cache with nix copy.
