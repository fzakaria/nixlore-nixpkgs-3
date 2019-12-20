From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Fri, 20 Dec 2019 22:08:27 +0000
Message-ID: <73223.c568105842@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-568105842
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ unfortunately `chown` could be called on anything by any `.php` script then. I'm hoping to get back to this after my [apache](https://github.com/NixOS/nixpkgs/pull/73113) pr is merged.
