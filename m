From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso: error nixos-install with nur packages
Date: Sun, 26 May 2019 19:55:54 +0000
Message-ID: <53582.c496026834@nixpkgs.nixlore.dev>
In-Reply-To: <53582@nixpkgs.nixlore.dev>
References: <53582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53582#issuecomment-496026834
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK this is not a problem limited to NUR, but more the fetch functions during install in general (I think?)
#42557
https://github.com/NixOS/nix/issues/2497
Not sure if there's a more official issue, though.
