From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyznap: init at 1.1.2
Date: Tue, 12 Feb 2019 09:03:25 +0000
Message-ID: <53563.c462675713@nixpkgs.nixlore.dev>
In-Reply-To: <53563@nixpkgs.nixlore.dev>
References: <53563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53563#issuecomment-462675713
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good to me, but I do not have commit rights.

However, now that all checks are passing, you have a good chance that a maintainer might actually take a look at this and merge it. 

You might also be interested add a custom NixOS module to ease configuration of pyznap, similar to e.g. [services.rsnapshot.*](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/rsnapshot.nix).
