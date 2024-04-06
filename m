From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easy wins for the `mono` closure size
Date: Sat, 06 Apr 2024 19:12:46 +0000
Message-ID: <69146.c2041170490@nixpkgs.nixlore.dev>
In-Reply-To: <69146@nixpkgs.nixlore.dev>
References: <69146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69146#issuecomment-2041170490
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not seeing Python 2 in the closure of `mono-6.12.0.122`. Was this fixed?

[This change](https://github.com/mono/mono/commit/524a8298d0c8cda332c17a743eaed69ce78f392d) first appeared in `mono-6.12.0.86`. Seems like this was resolved upstream.
