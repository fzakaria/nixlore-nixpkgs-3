From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 18:01:15 +0000
Message-ID: <12481.c172934906@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172934906
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, too. I'd be curious to know, though, why @edolstra set `visible = false` to the `binsh` option in 89e983786a4e2cf6dd238af4df6da373cc01e62b. There's probably a good reason for it, but I don't see it.
