From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: add mesa and libxshmfence
Date: Mon, 10 Dec 2018 21:27:18 +0000
Message-ID: <51328.c445979894@nixpkgs.nixlore.dev>
In-Reply-To: <51328@nixpkgs.nixlore.dev>
References: <51328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51328#issuecomment-445979894
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is a backport required here?
> 
> I'd say so, as dropbox updates itself in a FHSenv so stable will have the same problem.

Confirmed.  The same problem affects 18.09
