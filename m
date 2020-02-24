From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long startup and shutdown on 20.03 BETA
Date: Mon, 24 Feb 2020 09:49:59 +0000
Message-ID: <80871.c590240509@nixpkgs.nixlore.dev>
In-Reply-To: <80871@nixpkgs.nixlore.dev>
References: <80871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80871#issuecomment-590240509
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The graph looks like the slow startup isn't related to rngd, instead being caused by #60900?~~
I see dhcpcd isn't blocking display-manager startup or login.
