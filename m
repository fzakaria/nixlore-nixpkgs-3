From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re-run of nixos-rebuild may be failed if the first run of nixos-rebuild failed
Date: Mon, 11 May 2015 10:41:36 +0000
Message-ID: <7806.c100863699@nixpkgs.nixlore.dev>
In-Reply-To: <7806@nixpkgs.nixlore.dev>
References: <7806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7806#issuecomment-100863699
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #7669. Curl is updated in `release-14.12`, this shouldn't be happening anymore. Can you paste the output of `$ nix-store -qR $(which nixos-rebuild)`
