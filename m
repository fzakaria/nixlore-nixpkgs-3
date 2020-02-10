From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts{,-extra,-cjk}: update
Date: Mon, 10 Feb 2020 23:14:08 +0000
Message-ID: <79762.c584404639@nixpkgs.nixlore.dev>
In-Reply-To: <79762@nixpkgs.nixlore.dev>
References: <79762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79762#issuecomment-584404639
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agh, yet another outdated `sha256` error.

@GrahamcOfBorg build noto-fonts noto-fonts-extra noto-fonts-cjk

For what it's worth, a lot of the existing fonts also had their coverage expanded quite significantly, e.g. the Math font.
