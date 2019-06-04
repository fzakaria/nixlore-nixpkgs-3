From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamy: 2.1.1 -> 2.3.2
Date: Tue, 04 Jun 2019 01:06:46 +0000
Message-ID: <62613.r245192675@nixpkgs.nixlore.dev>
In-Reply-To: <62613@nixpkgs.nixlore.dev>
References: <62613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62613#pullrequestreview-245192675
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream uses go modules, would you mind updating the expression to [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
