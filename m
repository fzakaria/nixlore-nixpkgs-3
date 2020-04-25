From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] alacritty: backport 0.4.2
Date: Sat, 25 Apr 2020 15:57:24 +0000
Message-ID: <85908.c619400475@nixpkgs.nixlore.dev>
In-Reply-To: <85908@nixpkgs.nixlore.dev>
References: <85908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85908#issuecomment-619400475
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paumr You'll need to backport the commit that adds `cole-h` as a maintainer.
That would be in `maintainers-list.nix`.
