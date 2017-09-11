From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] traefik: init at 1.3.8
Date: Mon, 11 Sep 2017 17:43:16 +0000
Message-ID: <29243.c328604217@nixpkgs.nixlore.dev>
In-Reply-To: <29243@nixpkgs.nixlore.dev>
References: <29243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29243#issuecomment-328604217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if `traefik` would be build from source instead. In the past I opened a pull request so that traefik would vendorize all their source: https://github.com/containous/traefik/pull/969,
so it should be easy to build it from the release source tarball.
