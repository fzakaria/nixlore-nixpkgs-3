From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.3p1 -> 6.6.4p1
Date: Mon, 24 Feb 2020 21:39:07 +0000
Message-ID: <80978.c590561939@nixpkgs.nixlore.dev>
In-Reply-To: <80978@nixpkgs.nixlore.dev>
References: <80978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80978#issuecomment-590561939
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have to backport some version of those fixes to 19.09 and 20.03. As at least one of them provides some kind of remote code execution this has rather high severity.

Thoughts? @Ekleog
