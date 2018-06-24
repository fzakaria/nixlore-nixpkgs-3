From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: help does not function in --pure shell
Date: Sun, 24 Jun 2018 05:50:17 +0000
Message-ID: <17034.c399731495@nixpkgs.nixlore.dev>
In-Reply-To: <17034@nixpkgs.nixlore.dev>
References: <17034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17034#issuecomment-399731495
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pager such as less is an optional dependency. Users will have to manually include it when they use Python in `--pure` mode when they want the `help` function.
