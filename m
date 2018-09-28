From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: syntax highlight previews by default
Date: Fri, 28 Sep 2018 09:38:39 +0000
Message-ID: <47432.c425381241@nixpkgs.nixlore.dev>
In-Reply-To: <47432@nixpkgs.nixlore.dev>
References: <47432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47432#issuecomment-425381241
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Annoying that pygments and highlight have different command line arguments, so you can't just swap them with overrides…

I think that leaving it as highlight would be better as the default, since that's what upstream does. Then all we're doing is fixing a path rather than changing upstream's functionality.
