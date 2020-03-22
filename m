From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09 unblock] grafana: Drop Frostman from maintainers
Date: Sun, 22 Mar 2020 00:36:43 +0000
Message-ID: <83109.c602127496@nixpkgs.nixlore.dev>
In-Reply-To: <83109@nixpkgs.nixlore.dev>
References: <83109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83109#issuecomment-602127496
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that the eval here fails since the current state of 19.09 doesn't evaluate.

Running e.g. `nix-instantiate --eval --strict -A grafana.meta` confirms that the `meta`-section of `pkgs.grafana` is unbroken now -> merging.
