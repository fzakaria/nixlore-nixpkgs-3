From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Sat, 17 Nov 2018 18:07:33 +0000
Message-ID: <50427.c439636184@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439636184
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has changed from switching the channel name to tweaking `~/.nix-defexpr` to allow the unification of prefixes during `nix-env -iA` installs. I updated the PR description to reflect the new approach. This makes the PR backward-compatible and allows us to update and simplify the documentation.
