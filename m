From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-db: make it the default man provider
Date: Mon, 23 May 2016 20:46:25 +0000
Message-ID: <15646.c221091125@nixpkgs.nixlore.dev>
In-Reply-To: <15646@nixpkgs.nixlore.dev>
References: <15646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15646#issuecomment-221091125
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. it will fallback to piping to stdout if the $PAGER is missing which is fair enough IMO.
