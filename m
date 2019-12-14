From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 14 Dec 2019 18:39:20 +0000
Message-ID: <75138.c565741614@nixpkgs.nixlore.dev>
In-Reply-To: <75138@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#issuecomment-565741614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, for xapps? then you can use makeWrapper, here's an example for minecraft: https://github.com/NixOS/nixpkgs/blob/9ace40c7651dd15694c30a6a234b489d2750f765/pkgs/games/minecraft/default.nix#L113
