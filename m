From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Wed, 17 Apr 2019 15:52:12 +0000
Message-ID: <59595.c484149359@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-484149359
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds to me like you want

https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373294811

I still use that patch, it still works. I'm just too lazy to fix ldd and try to upstream it.
