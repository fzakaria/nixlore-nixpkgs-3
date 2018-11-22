From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: implement `setPrio`
Date: Thu, 22 Nov 2018 09:01:52 +0000
Message-ID: <50561.c440959323@nixpkgs.nixlore.dev>
In-Reply-To: <50561@nixpkgs.nixlore.dev>
References: <50561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50561#issuecomment-440959323
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is a no-op readability change; do you think exposing implementation is better?

Well, to me it just seems strange to expose just two particular priority values out of the whole range.

I do use `setPrio` in my config to influence the priority of the manual pages.

> (for example, if there are other frequent `meta` overrides, improving visibility of `addMetaAttrs` could be indeed useful)

I don't think I use any others, though.
