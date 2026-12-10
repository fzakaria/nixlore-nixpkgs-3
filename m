From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: 6.3.1 -> 6.3.4
Date: Thu, 10 Dec 2026 00:26:31 +0000
Message-ID: <600033.c7570497281@nixpkgs.nixlore.dev>
In-Reply-To: <600033@nixpkgs.nixlore.dev>
References: <600033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600033#issuecomment-7570497281
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210002631.2omvLIrXCsDBW6atO6jOavgY4lqEv6Xb-WDyT6xtCX0@z>

it looks like those security issues need backports of older versions, not this one. i marked https://github.com/NixOS/nixpkgs/pull/592479 for backport for 26.11, but 26.05 will need manual work
