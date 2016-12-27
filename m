From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] syncthing: 0.14.7 -> 0.14.15 (for NixOS 16.09)
Date: Tue, 27 Dec 2016 21:24:31 +0000
Message-ID: <21256.c269384732@nixpkgs.nixlore.dev>
In-Reply-To: <21256@nixpkgs.nixlore.dev>
References: <21256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21256#issuecomment-269384732
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it compiles! Apparently it was not `syncthing-gtk` at all, @grahamc please merge this.

If anyone wants to run syncthing-gtk on nixos-16.09, then we could cherry-pick the commit of #21446, but I leave it as it is for the time being, as I am not using it.
