From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 1.1.0 -> 1.6.1
Date: Tue, 18 Feb 2020 21:06:25 +0000
Message-ID: <80403.c587848338@nixpkgs.nixlore.dev>
In-Reply-To: <80403@nixpkgs.nixlore.dev>
References: <80403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80403#issuecomment-587848338
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mind adding ` badPlatforms = lib.platforms.darwin;` to the meta, so hydra isn't constantly reevaluating it.
