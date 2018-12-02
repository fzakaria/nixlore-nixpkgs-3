From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mumble doesn't display anything
Date: Sun, 02 Dec 2018 15:40:54 +0000
Message-ID: <51196.c443516962@nixpkgs.nixlore.dev>
In-Reply-To: <51196@nixpkgs.nixlore.dev>
References: <51196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51196#issuecomment-443516962
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -f https://github.com/nixos/nixpkgs/archive/65b2552.tar.gz mumble && ./result/bin/mumble` has the same problem for me (65b2552 is the current HEAD of that PR)
