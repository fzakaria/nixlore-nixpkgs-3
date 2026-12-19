From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: add gui.enable option
Date: Sat, 19 Dec 2026 09:24:05 +0000
Message-ID: <602182.r6422745925@nixpkgs.nixlore.dev>
In-Reply-To: <602182@nixpkgs.nixlore.dev>
References: <602182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602182#pullrequestreview-6422745925
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! The module changes and test coverage look good. I tested the diff on top of `nixos-unstable` (`23bf3288d87f`) on `x86_64-linux`; all seven nodes passed, including the GUI launch and OCR check. I only have a small documentation correction inline.

Reviewed-by: novalkun <novalkun@users.noreply.github.com>
