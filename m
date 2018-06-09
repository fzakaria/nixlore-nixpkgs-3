From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.0-rcgit.24 -> 1.2.0-rcgit.29
Date: Sat, 09 Jun 2018 20:57:12 +0000
Message-ID: <41549.c395998396@nixpkgs.nixlore.dev>
In-Reply-To: <41549@nixpkgs.nixlore.dev>
References: <41549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41549#issuecomment-395998396
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I assume you added yourself to `maintainer-list.nix` because you would like to become a maintainer of this package. In this case you need to modify the package `meta.maintainers` attribute as well:   `maintainers = with maintainers; [ melsigl ];`
