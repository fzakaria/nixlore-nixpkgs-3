From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 17:49:56 +0000
Message-ID: <606511.c8002842155@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#issuecomment-8002842155
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223174956.whhpXvbCAMsaI5ama2HZIdmEIKMB4AIAtp6R2xqEi-o@z>

I found some package to check against, and for example `(postgresql.withPackages (p: [ p.postgis ])).meta.license.licenses` properly shows all three licenses now.
