From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: init at v0.4.0
Date: Thu, 28 Feb 2019 18:35:36 +0000
Message-ID: <52441.r209239330@nixpkgs.nixlore.dev>
In-Reply-To: <52441@nixpkgs.nixlore.dev>
References: <52441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52441#pullrequestreview-209239330
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure the proper way to test this here.
Seeing that it depends on either a [`runc` or `containerd` backend](https://github.com/moby/buildkit#quick-start).

Additionally it's using a version placeholder [`0.0.0+unknown`](https://github.com/moby/buildkit/blob/2bd8e6cb2b4204fb77c467e323be12c0b35a2a43/version/version.go#L25) in the help menus.
Perhaps there's a simple way to inject this.
