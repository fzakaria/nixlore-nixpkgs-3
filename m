From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-sasl: Remove private libs from .la files (fixes spice build)
Date: Sat, 08 Dec 2018 16:54:49 +0000
Message-ID: <51651.c445473068@nixpkgs.nixlore.dev>
In-Reply-To: <51651@nixpkgs.nixlore.dev>
References: <51651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51651#issuecomment-445473068
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to `pruneLibtoolFiles`. Opted to keep the existing openssl modifications in `postInstall`, though it's most likely unnecessary.
