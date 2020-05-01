From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Fri, 01 May 2020 10:26:06 +0000
Message-ID: <84330.c622333633@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#issuecomment-622333633
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's my take, too, @rnhmjoj. :shipit: Let's ship it!

Good, let's do it.

> Should it be backported to 20.03 or would that be too surprising a change?

Uhm, I'm not too keen on backporting non-bugfix changes after the feature-freeze. It should probably be safe but it may have some unintended consequences...
