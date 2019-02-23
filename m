From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: add patch for upstream issue #270
Date: Sat, 23 Feb 2019 08:14:06 +0000
Message-ID: <56229.c466628074@nixpkgs.nixlore.dev>
In-Reply-To: <56229@nixpkgs.nixlore.dev>
References: <56229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56229#issuecomment-466628074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you base it on top of staging or not reflow the arguments? Otherwise we will need to manually resolve the conflict when merging staging to master.

https://github.com/NixOS/nixpkgs/commit/606ceda352de9830cc5e01c169571e742d88fb15#diff-a10379e9085e04bd159901d26e5a311e
