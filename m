From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Mon, 30 Aug 2021 22:58:57 +0000
Message-ID: <66716.c908761503@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-908761503
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this same issue on NixOS nixos-20.09.3301.42809feaa9f and Ubuntu `ubuntu-latest` on github actions. Adding `cacert` fixes it though.
