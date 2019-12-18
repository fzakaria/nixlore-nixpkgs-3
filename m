From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newer version of pango seems to have broken a few packages
Date: Wed, 18 Dec 2019 17:51:40 +0000
Message-ID: <75790.c567140306@nixpkgs.nixlore.dev>
In-Reply-To: <75790@nixpkgs.nixlore.dev>
References: <75790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75790#issuecomment-567140306
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lutris is broken too - not an urgent requirement but just making you fine folks aware!

It's a failure in the dependency chain, in this case `pangox-compat`.
