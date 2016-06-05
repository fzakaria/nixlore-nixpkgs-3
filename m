From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-wrapper: Wrap interpreter rather than script
Date: Sun, 05 Jun 2016 12:04:01 +0000
Message-ID: <7931.c223809463@nixpkgs.nixlore.dev>
In-Reply-To: <7931@nixpkgs.nixlore.dev>
References: <7931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7931#issuecomment-223809463
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is broken in the same way that the current wrapping mechanism is broken,
it leaks python-path to sub-processes, that may have a different oath and/or python major version
