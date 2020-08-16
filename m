From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Sun, 16 Aug 2020 02:31:51 +0000
Message-ID: <63500.c674469516@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-674469516
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn merged a PR that gets gi-pango working (along with a bunch of related gi-* packages):

https://github.com/NixOS/nixpkgs/pull/95434/files

It may be easier to get Taffybar working now with this PR merged in.

------------------------------------

Also, note that the branch off date for 20.09 is approaching, so if you're interested in Taffybar working in the next release, I'd recommend sending a PR for this over the next week or two:

https://github.com/NixOS/nixpkgs/issues/95535
