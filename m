From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker + Kubernetes = no default bridge, commands fail
Date: Sun, 27 Dec 2020 05:46:11 +0000
Message-ID: <71040.c751429464@nixpkgs.nixlore.dev>
In-Reply-To: <71040@nixpkgs.nixlore.dev>
References: <71040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71040#issuecomment-751429464
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One solution is to make Kubernetes use CRI-O instead of Docker. However, it's not very straightforward, but that's what I ended up doing.

Might try finding time to clean up my Nix files...
