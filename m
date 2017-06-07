From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Wed, 07 Jun 2017 08:16:04 +0000
Message-ID: <25892.c306723813@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-306723813
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like all the changes — just one thing to add, which is that I think the X resources should be loaded before user sessions to make sure that they apply to the display manager too. I'm not sure if there's a way to do that in one place for all the display managers, considering that (AFAIU) it's the display manager's responsibility to start the X server.
