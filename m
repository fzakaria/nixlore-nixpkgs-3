From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Sat, 17 Feb 2018 20:58:04 +0000
Message-ID: <35075.c366470877@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366470877
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking its still WIP as many other packages that do `throw` in src will be broken by check-meta. But I don't want to touch them before we decide what to do with #34755 as it proposes a better syntax than 37dedf64536f366df730584b5fb285b0469d2bea.
