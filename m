From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make oa_ded link as well as openarena.
Date: Tue, 05 Nov 2019 09:55:49 +0000
Message-ID: <71122.c549749956@nixpkgs.nixlore.dev>
In-Reply-To: <71122@nixpkgs.nixlore.dev>
References: <71122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71122#issuecomment-549749956
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm really confused because while the diff shows that I removed that link the blame view doesn't show the openarena-server link at all https://github.com/NixOS/nixpkgs/blame/67effde499ffb60da484ebbbd643c6dc69f8eb77/pkgs/games/openarena/default.nix. Either way, I'll change the oa_ded to openarena-server and that should fix everything.
