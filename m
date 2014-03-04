From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Tue, 04 Mar 2014 17:45:46 +0000
Message-ID: <1681.c36652316@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-36652316
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @bjornfor. Current behaviour is confusing and it's not worth saving a few bytes by retaining it (especially since less is very likely to be around anyway, so the net difference for most systems will be 0).
