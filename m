From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Fri, 06 Nov 2015 01:15:44 +0000
Message-ID: <10800.c154253092@nixpkgs.nixlore.dev>
In-Reply-To: <10800@nixpkgs.nixlore.dev>
References: <10800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10800#issuecomment-154253092
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @the-kenny for catching that. I'll definitely fix it.

As for the "copy stuff to home" approach, I didn't aim to fix it here, but I'd be glad to tackle it in the future once I have the game actually running the way I like.

For dfhack being in a separate package, #9972 added that. @robbinch said he thought this approach might be better, but honestly either way is fine with me as long as it's easy to the end-user. The problem with #9972 is you have to do some manual installation, I think. I don't like that. If you prefer the packages separate, I could focus on improving that separate package, including some of the refactoring I did as a part of this. It will be quite discouraging, though, to go through a third iteration of this package.
