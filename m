From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Fri, 03 Aug 2018 10:01:33 +0000
Message-ID: <43127.c410207369@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410207369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polkit uses javascript to allow system administrators to override rules, the requirements were bumped in 0.114: https://cgit.freedesktop.org/polkit/commit/?id=81b92d6c36a086fb370b69440b0a05dfbfa23085

Yep, something small like lua or lisp would be nicer though.
