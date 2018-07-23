From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate packageOverrides?
Date: Mon, 23 Jul 2018 15:19:17 +0000
Message-ID: <43266.c407095411@nixpkgs.nixlore.dev>
In-Reply-To: <43266@nixpkgs.nixlore.dev>
References: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266#issuecomment-407095411
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

packageOverrides is implemented as a stage of nixpkgs which behaves just like an overlay, so I'm not sure I understand how this makes a difference.

Although at this point it almost seems to me like removing overlays again might be better :see_no_evil:
