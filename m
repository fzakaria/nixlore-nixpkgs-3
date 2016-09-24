From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Sat, 24 Sep 2016 21:18:40 +0000
Message-ID: <18928.c249388207@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#issuecomment-249388207
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Thanks for working on this!

I think it might be appropriate to maintain aliases to the old attribute names for a release cycle to not break peoples' configuration unexpectedly. I also think this change could use a mention in the release notes.

This is also a good opportunity to clean up the attribute names, for example, instead of `fonts.anonymousPro` and `fonts.dejavu_fonts` we could have `fonts.anonymous-pro` and `fonts.dejavu-fonts`…
