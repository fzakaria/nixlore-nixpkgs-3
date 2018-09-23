From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Sun, 23 Sep 2018 13:47:18 +0000
Message-ID: <33898.c423817772@nixpkgs.nixlore.dev>
In-Reply-To: <33898@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#issuecomment-423817772
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only get "related packages" for only 2 options in the entire manpage. Namely `tmux` and `xen`. Is this expected behaviour?

Well, if somebody else (i.e. not me) would add more of those we would have more of them. Duh.

Meanwhile, I plan to add some more of those automatically by adding `relatedPackages` to things that are `types.package`. Having all real services have `.package` of `types.package` type seems like a good idea to me, but that requires a bunch of tiresome manual work I don't like doing.
