From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: fix formatting of option examples
Date: Sat, 04 Jul 2015 22:43:39 +0000
Message-ID: <8630.c118560925@nixpkgs.nixlore.dev>
In-Reply-To: <8630@nixpkgs.nixlore.dev>
References: <8630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8630#issuecomment-118560925
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Agreed.

For example, the "default" value of [fonts.fontconfig.ultimate.rendering](https://nixos.org/nixos/manual/ch-options.html#opt-fonts.fontconfig.ultimate.rendering) is also badly formatted in the manual, but this cannot be fixed using the `literalExample` function because then the module, by default, would set the option to be text rather than an attribute set.

Getting the document generator to support correctly displaying attribute sets (and lists) would solve this.
