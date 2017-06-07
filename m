From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.thumbor: fix package
Date: Wed, 07 Jun 2017 03:14:17 +0000
Message-ID: <26437.c306674556@nixpkgs.nixlore.dev>
In-Reply-To: <26437@nixpkgs.nixlore.dev>
References: <26437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26437#issuecomment-306674556
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a weird issue where `argparse` is included in `propagatedBuildInputs` for `thumbor` but `nix-build` is complaining that it cannot find it. Has anyone seen this before?
