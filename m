From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Thu, 30 Jun 2016 15:17:38 +0000
Message-ID: <16130.c229691354@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-229691354
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this needs improvements in nix exactly. The question is, do we want hydra to be downloading from arbitrary places on the web or not? If so, we should allow downloads during restricted mode. If not, not.
