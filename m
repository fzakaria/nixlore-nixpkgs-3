From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Backport steam chrootenv improvements
Date: Wed, 11 Nov 2015 12:20:52 +0000
Message-ID: <10966.c155762923@nixpkgs.nixlore.dev>
In-Reply-To: <10966@nixpkgs.nixlore.dev>
References: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966#issuecomment-155762923
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm afraid this would be too serious a change for 15.09 -- Steam is essentially redone anew, with its own bugs (see for example https://github.com/NixOS/nixpkgs/issues/10950).

I can backport the patch without all the Steam changes (it should be simple) but now I see another hypothetical problem of some user relying on current behavior of `lib -> lib32`. What do you think?
