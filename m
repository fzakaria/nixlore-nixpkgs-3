From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Mon, 28 Jul 2014 17:16:30 +0000
Message-ID: <3382.c50368347@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-50368347
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the Nix installer should just run `nix-env -i cacert` (with Nix's profile.sh setting `SSL_CERT_FILE` appropriately).
