From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 17.0.352 -> 17.5.327
Date: Mon, 02 Dec 2019 18:40:42 +0000
Message-ID: <67983.c560525513@nixpkgs.nixlore.dev>
In-Reply-To: <67983@nixpkgs.nixlore.dev>
References: <67983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67983#issuecomment-560525513
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SideFX responded with:

> Houdini 18 bumped up its Qt version to 5.12 which has a new package dependency on Linux.
> 
> If you install the "libxkbcommon-x11" package (might be named slightly differently on your OS), then I believe that would fix the startup problems.
> 
> The new package dependency is subtly mentioned on our System Requirements page:
> https://www.sidefx.com/Support/system-requirements/

I haven't had a chance to look into it any further yet...
