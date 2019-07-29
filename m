From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: fix hashes
Date: Mon, 29 Jul 2019 12:44:40 +0000
Message-ID: <65468.c515975690@nixpkgs.nixlore.dev>
In-Reply-To: <65468@nixpkgs.nixlore.dev>
References: <65468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65468#issuecomment-515975690
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vgo2nix seems to mess up for some repositories, it seems like nix-prefetch-git is returning the wrong hash already. (which added it to my store so I didn't notice)

cc @adisbladis
