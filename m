From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build system with `boot.plymouth.enable = true`
Date: Mon, 08 Aug 2016 12:54:35 +0000
Message-ID: <17513.c238226566@nixpkgs.nixlore.dev>
In-Reply-To: <17513@nixpkgs.nixlore.dev>
References: <17513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17513#issuecomment-238226566
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sense hidden parameters D: To make sure we are on the same page: try commit 4fb05dc8b9bee1d25005269c12e388558d39d3cd (tested it right now, latest master ATM). Do you have `build-use-sandbox = true`?
