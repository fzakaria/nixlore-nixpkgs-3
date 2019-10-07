From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jikes: removing
Date: Mon, 07 Oct 2019 19:44:40 +0000
Message-ID: <70666.c539173083@nixpkgs.nixlore.dev>
In-Reply-To: <70666@nixpkgs.nixlore.dev>
References: <70666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70666#issuecomment-539173083
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cke You need to remove the callPackage in `all-packages.nix` and add an alias to `aliases.nix`.
