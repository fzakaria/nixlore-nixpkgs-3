From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-go: 1.12.1 -> 1.13.0
Date: Fri, 05 Jul 2019 00:16:04 +0000
Message-ID: <64278.r258185974@nixpkgs.nixlore.dev>
In-Reply-To: <64278@nixpkgs.nixlore.dev>
References: <64278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64278#pullrequestreview-258185974
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream uses go modules, would you mind updating the expression to use [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
