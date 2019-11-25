From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-options-doc: fix string context issues
Date: Mon, 25 Nov 2019 12:08:39 +0000
Message-ID: <73966.c558127178@nixpkgs.nixlore.dev>
In-Reply-To: <73966@nixpkgs.nixlore.dev>
References: <73966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73966#issuecomment-558127178
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: I don't know those parts too well yet, but saw the check. The check emits a better error message in comparison to the `toFile` error. I thought it would make sense to get this out of the way in the context of `documentation.nixos.includeAllModules` to maybe reduce confusion. 

Maybe it would also make sense to include some additional pointers of how to go about it - or some type of flag to ignore if it's just for local use in the manpage.

Otoh, in general it seems to me like It greatly reduces usefulness if one would have to go and fix upstream modules from repos like home-manager, just to have the options being shown in the manpage.

What do you think?
