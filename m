From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Closure size WIP
Date: Thu, 28 Jan 2016 13:06:14 +0000
Message-ID: <11597.c176175206@nixpkgs.nixlore.dev>
In-Reply-To: <11597@nixpkgs.nixlore.dev>
References: <11597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11597#issuecomment-176175206
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Jan 28, 2016 at 04:39:18AM -0800, Vladimír Čunát wrote:

> `qtbase` linking to libpq should be fixed by 363f667. 
> I don't see a connection between qt and iodbc in the nix
> expressions.

I just see iodbc related error upper in log before libpq's one.
