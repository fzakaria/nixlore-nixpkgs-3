From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: run make install in parallel
Date: Mon, 16 Dec 2019 17:31:33 +0000
Message-ID: <75696.c566161874@nixpkgs.nixlore.dev>
In-Reply-To: <75696@nixpkgs.nixlore.dev>
References: <75696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75696#issuecomment-566161874
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems weird! Is Linux building things in the install phase? I
> always assumed that `make install` would just do `install` / `cp` so
> that cores wouldn't make a difference, and the bottleneck would be IO.

It does build things in the install phase as well, I just noticed.
