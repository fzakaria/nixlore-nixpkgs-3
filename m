From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revive multiple outputs for Haskell packages.
Date: Fri, 08 Dec 2017 21:43:00 +0000
Message-ID: <32112.c350379511@nixpkgs.nixlore.dev>
In-Reply-To: <32112@nixpkgs.nixlore.dev>
References: <32112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32112#issuecomment-350379511
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the issue, `symlinkJoin` doesn't handle multiple outputs at all. This is a bit deeper rabbit hole than I thought, will give it a few more days.
