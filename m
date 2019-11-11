From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Mon, 11 Nov 2019 11:28:09 +0000
Message-ID: <73064.c552405818@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#issuecomment-552405818
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had (wrongly?) assumed that migrating here would be a simple XML
modification we could detect the need for in a preStart and do
idempotently.  If that's not the case here then I agree just not
attempting to do any migration is the best.
