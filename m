From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytop: init at 0.4.0
Date: Sun, 02 Feb 2020 08:45:54 +0000
Message-ID: <79021.c581112591@nixpkgs.nixlore.dev>
In-Reply-To: <79021@nixpkgs.nixlore.dev>
References: <79021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79021#issuecomment-581112591
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir Can we remove gotop and add migration instructions in `aliases.nix`?

There is no parity in functionality between ytop and gotop yet (e.g. mouse usage isn't implemented in ytop yet). So I would say we can remove gotop at some point in the future (maybe when ytop 1.x.x will be out), but not now.
