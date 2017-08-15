From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: run as non-root user by default
Date: Tue, 15 Aug 2017 15:03:22 +0000
Message-ID: <28189.c322494663@nixpkgs.nixlore.dev>
In-Reply-To: <28189@nixpkgs.nixlore.dev>
References: <28189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28189#issuecomment-322494663
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should I do to become maintainer ?

Add your-self to the `meta.maintainer` field of the module.
Which also require you to add your-self to the https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix file.
