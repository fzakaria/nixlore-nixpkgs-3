From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix minimal version: 1.11 -> 2.0
Date: Thu, 30 Aug 2018 13:20:34 +0000
Message-ID: <45779.c417316654@nixpkgs.nixlore.dev>
In-Reply-To: <45779@nixpkgs.nixlore.dev>
References: <45779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45779#issuecomment-417316654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in this case, either you have `nix` command and thus you have nix2 and should not have a problem yet, or you don't have it and can't run `nix upgrade-nix`.  _Well, yes, you probably might be in some edge case when `nixos-rebuild` uses nix1 but you still have nix2 in your env._
