From: "hdgarrood" <hdgarrood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript failing to build
Date: Tue, 19 Mar 2019 21:19:17 +0000
Message-ID: <53597.c474588764@nixpkgs.nixlore.dev>
In-Reply-To: <53597@nixpkgs.nixlore.dev>
References: <53597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53597#issuecomment-474588764
X-GitHub-Login: hdgarrood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peti, purescript maintainer here. We do get occasional reports from nix users that it’s not available on nixpkgs because of the GHC version or library versions we’re using, but it just doesn’t make sense for us to devote maintenance time to keeping everything up to date. I’d prefer that Nixpkgs find a way to build against the dependencies specified by our stack.yaml rather than whatever happens to be in Nixpkgs.
