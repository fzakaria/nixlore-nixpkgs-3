From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Wed, 03 Jul 2019 09:45:02 +0000
Message-ID: <57677.c508022762@nixpkgs.nixlore.dev>
In-Reply-To: <57677@nixpkgs.nixlore.dev>
References: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-508022762
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone in favor of a `socket` option (potentially `readOnly`) so we can stop using so many magic strings all over NixOS modules every time we want to refer to a socket? Other modules like `mysql` would benefit from this as well. If so, let me know and I can whip something up.
