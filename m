From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Licenses: prefer spdx.org and improve docs
Date: Wed, 30 Jul 2014 18:25:56 +0000
Message-ID: <3408.c50658540@nixpkgs.nixlore.dev>
In-Reply-To: <3408@nixpkgs.nixlore.dev>
References: <3408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3408#issuecomment-50658540
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the first way(`licenses."GPL-2.0+"`) checked in any way? If `licenses."foobarbazmycustomlicense"` is accepted then I'd definitely be against allowing this style at all. If it only allows ‘valid’ strings then I'm still slightly against it, it's better to have one and only one way to specify a license rather than multiple: it makes tooling easier.
