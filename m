From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: Use mktemp -d in nix-prefetch-git.
Date: Mon, 25 Aug 2014 13:21:42 +0000
Message-ID: <3784.c53262473@nixpkgs.nixlore.dev>
In-Reply-To: <3784@nixpkgs.nixlore.dev>
References: <3784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3784#issuecomment-53262473
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, we shouldn't use /tmp ever.
