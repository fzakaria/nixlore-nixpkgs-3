From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab:12.8.8 -> 12.8.9
Date: Mon, 20 Apr 2020 20:48:15 +0000
Message-ID: <85623.c616800681@nixpkgs.nixlore.dev>
In-Reply-To: <85623@nixpkgs.nixlore.dev>
References: <85623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85623#issuecomment-616800681
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did set `NIX_PATH=nixpkgs=/path/to/nixpkgs-gitlab`, and then invoked `update.py`, which uses a nix-shell to provide bundix.

This should be correct, shouldn't it?
