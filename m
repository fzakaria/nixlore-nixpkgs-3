From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hub: 2.12.1 -> 2.12.2
Date: Fri, 12 Jul 2019 06:43:57 +0000
Message-ID: <64652.c510767776@nixpkgs.nixlore.dev>
In-Reply-To: <64652@nixpkgs.nixlore.dev>
References: <64652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64652#issuecomment-510767776
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream uses go modules, should we update the expression to use [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
