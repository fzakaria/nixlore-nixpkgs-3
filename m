From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchpatch: quote excludes
Date: Sun, 15 Jul 2018 12:19:32 +0000
Message-ID: <43538.c405088251@nixpkgs.nixlore.dev>
In-Reply-To: <43538@nixpkgs.nixlore.dev>
References: <43538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43538#issuecomment-405088251
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're at it: I think it would be neat to add an option to reverse a patch. That can already be done with `${args.postFetch or ""}` right now though and could be considered feature creep. What do you think?
