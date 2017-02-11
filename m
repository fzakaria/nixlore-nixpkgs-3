From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Sat, 11 Feb 2017 16:40:55 +0000
Message-ID: <17126.c279158225@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-279158225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very common that people are confused from `nix-env` not using nixpkgs config from nixos config.  I put it into a separate `*.nix` file and import in both; I haven't seen a better approach yet &ndash; maybe it could be suggested in the docs.  (But it seems a digression from the original topic.)
