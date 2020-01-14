From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Nixpkgs manual structure: visibility of package usage notes
Date: Tue, 14 Jan 2020 15:51:38 +0000
Message-ID: <77555.c574240724@nixpkgs.nixlore.dev>
In-Reply-To: <77555@nixpkgs.nixlore.dev>
References: <77555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77555#issuecomment-574240724
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The part Builders describes builder functions as well as packages obtained using some of those functions. I suppose the chapter Packages could become a part Packages.

That definitely sounds like an improvement.

>I merged all of it together with as reason basically a comment you made:
>> On the other hand, I think the package notes are a mess right now, as there is no separation between notes of type «this is how you update X.org» and «this is how you use Steam»

I tried to create _some_ separation at least for clear-cut cases with muddy cases getting assigned wherever they felt slightly less mis-fitting. I think we eventually need to have this separation here, so that we can tell the users that one chapter is useful for them even if they are not yet ready to edit non-plain-data Nix expressions.
