From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wealthfolio: add OIDC options
Date: Wed, 23 Dec 2026 18:51:51 +0000
Message-ID: <606571.c8004777386@nixpkgs.nixlore.dev>
In-Reply-To: <606571@nixpkgs.nixlore.dev>
References: <606571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606571#issuecomment-8004777386
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code looks fine to me. Have you been able to test it with working OIDC? I don't have any myself so I can't really test that part.
Shouldn't we ensure `authRequired` -> `oidc.enable` too ?
Were you able to run it and confirm you could connect through OIDC ?
