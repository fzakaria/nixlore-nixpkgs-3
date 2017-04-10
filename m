From: "lpenz" <lpenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set aspell's data-dir through ASPELL_CONF in a wrapper
Date: Mon, 10 Apr 2017 21:27:10 +0000
Message-ID: <24425.c293084148@nixpkgs.nixlore.dev>
In-Reply-To: <24425@nixpkgs.nixlore.dev>
References: <24425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24425#issuecomment-293084148
X-GitHub-Login: lpenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!
Commit message updated.
I tested it with nix-env and inside the nixos/nix docker image that os docker hub - although I think they have the same behaviour - i.e. no $NIX_PROFILES
