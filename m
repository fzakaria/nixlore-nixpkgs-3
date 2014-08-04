From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Give fail2ban systemd support
Date: Mon, 04 Aug 2014 19:55:20 +0000
Message-ID: <3429.c51108951@nixpkgs.nixlore.dev>
In-Reply-To: <3429@nixpkgs.nixlore.dev>
References: <3429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3429#issuecomment-51108951
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: It wasn't in the module list before now, and I'm not sure what the reason was. The expression is written such that it's activated automatically if it's imported, so maybe that's why? Perhaps someone should add an `enable` option?
