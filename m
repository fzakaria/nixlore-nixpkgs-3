From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.12.c.1 -> 2.12.c.2
Date: Thu, 21 May 2020 16:01:07 +0000
Message-ID: <85525.c632177032@nixpkgs.nixlore.dev>
In-Reply-To: <85525@nixpkgs.nixlore.dev>
References: <85525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85525#issuecomment-632177032
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/88149

I'll just keep the ASAN override locally since it seems like it isn't a problem as long as someone doesn't use a hardened malloc.
