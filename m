From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing options
Date: Tue, 21 Aug 2018 21:26:14 +0000
Message-ID: <44233.c414827121@nixpkgs.nixlore.dev>
In-Reply-To: <44233@nixpkgs.nixlore.dev>
References: <44233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44233#issuecomment-414827121
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test this with link definitions? It looks like you used `range` instead of `assertRange` at https://github.com/NixOS/nixpkgs/pull/44233/commits/b2f17900700931ccc7a31c766f32ecbc2a24d4b7#diff-7d08c03fc593d925ed022e395579c866R33, which completely breaks link configurations. See #45447.
