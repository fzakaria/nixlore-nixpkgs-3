From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.5, unbreak?
Date: Tue, 04 Jun 2019 19:54:25 +0000
Message-ID: <58151.c498818605@nixpkgs.nixlore.dev>
In-Reply-To: <58151@nixpkgs.nixlore.dev>
References: <58151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58151#issuecomment-498818605
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, AFAIU if a dep is broken then the package can't be built without having allowed the dep, so marking it as broken should not make anything additional broken.
