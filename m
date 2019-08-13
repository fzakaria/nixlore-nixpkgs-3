From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Tue, 13 Aug 2019 16:53:22 +0000
Message-ID: <56067.c520916972@nixpkgs.nixlore.dev>
In-Reply-To: <56067@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520916972
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that correct?

No, my point was to remove duplicated sub-expressions in two definitions of `gssSupport` but, as you note in #66546, that needs a different semantics for `.override (old: ...)`.
