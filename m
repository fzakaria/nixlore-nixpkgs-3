From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Mon, 23 Mar 2020 22:40:52 +0000
Message-ID: <81207.c602895277@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-602895277
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse I got to making the patch that does what I described https://github.com/NixOS/nixpkgs/pull/81207/commits/81ae12d9f03bd66f80158fb4cda645440cf01dd6, though it's not the best. You will get an exception if you use the package outside nixos, perhaps we can fallback to the oldcode.
