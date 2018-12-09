From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: add mesa and libxshmfence
Date: Sun, 09 Dec 2018 11:58:12 +0000
Message-ID: <51328.c445531323@nixpkgs.nixlore.dev>
In-Reply-To: <51328@nixpkgs.nixlore.dev>
References: <51328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51328#issuecomment-445531323
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is a backport required here?

I'd say so, as dropbox updates itself in a FHSenv so stable will have the same problem.
