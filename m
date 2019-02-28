From: "csingley" <csingley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tautulli/plexpy: 1.4.25 -> 2.1.26 (renamed)
Date: Thu, 28 Feb 2019 12:39:58 +0000
Message-ID: <56171.c468257954@nixpkgs.nixlore.dev>
In-Reply-To: <56171@nixpkgs.nixlore.dev>
References: <56171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56171#issuecomment-468257954
X-GitHub-Login: csingley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp 
See [ecbe7b0](https://github.com/NixOS/nixpkgs/commit/ecbe7b06dcc3aacf53f940064d357290770987e1)
Please incorporate those changes (using `systemd.tmpfiles.rules` instead of `systemd.services.tautulli.preStart` and `systemd.services.tautulli.serviceConfig.PermissionsStartOnly`), so we can get a solid package committed without any deprecated functionality.

Thanks again for bringing this up to date.
