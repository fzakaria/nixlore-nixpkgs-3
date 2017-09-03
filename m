From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: expose control socket
Date: Sun, 03 Sep 2017 16:41:44 +0000
Message-ID: <28938.c326815927@nixpkgs.nixlore.dev>
In-Reply-To: <28938@nixpkgs.nixlore.dev>
References: <28938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28938#issuecomment-326815927
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer it were hidden behind an `enable` option.

Also, the service now has two `preStart`s (probably from git-rebase).
