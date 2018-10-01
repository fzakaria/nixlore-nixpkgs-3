From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Mon, 01 Oct 2018 16:40:24 +0000
Message-ID: <47411.c425976651@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-425976651
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I only tried small programs so far ;) Too bad that docker has this this limitation...

My code also only relies on `writeReferencesToFile`. See about [here](https://github.com/ContainerSolutions/nixpkgs-overlay/blob/master/docker-tools.nix#L46-L49).
