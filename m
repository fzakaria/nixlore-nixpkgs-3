From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Sun, 02 Sep 2018 08:09:15 +0000
Message-ID: <45919.c417912791@nixpkgs.nixlore.dev>
In-Reply-To: <45919@nixpkgs.nixlore.dev>
References: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919#issuecomment-417912791
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about gating it behind a flag or an env var? That way it's opt in, but people can start experimenting with it bug upstream if it's not usable enough.
