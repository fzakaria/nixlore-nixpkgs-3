From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 7.4.909 -> 8.1.1517
Date: Mon, 10 Jun 2019 06:39:07 +0000
Message-ID: <62934.c500308917@nixpkgs.nixlore.dev>
In-Reply-To: <62934@nixpkgs.nixlore.dev>
References: <62934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62934#issuecomment-500308917
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested some basic functionality, such as `:py3 print("hello")` and `:ruby print("hello")`. I also verified that it builds with `usePython27` set (and that `:py print("hello")` works there). I was somewhat tempted to just enable both python2 and python3 simultaneously, which apparently works with some limitations, but decided it was better not to.
