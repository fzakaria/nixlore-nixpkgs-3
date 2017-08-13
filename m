From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Port Nix Pills in to a document produced by Nixpkgs
Date: Sun, 13 Aug 2017 10:31:23 +0000
Message-ID: <27908.c322034047@nixpkgs.nixlore.dev>
In-Reply-To: <27908@nixpkgs.nixlore.dev>
References: <27908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27908#issuecomment-322034047
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so some notes now that I ported the fifth pill:

1. Some variables were quoted ("a"); I removed quotes and added literals to make style consistent.
2. I followed @grahamc by using literals for code but I did noticed there are ``` tags; maybe the literals should be replaced at some point.
3. Some paragraphs were ambiguous in that there was a line break in the middle without a gap line. In those cases I removed the break since they seemed like one paragraph rather than two.
4. The link to the functions section in the manual was broken; I had to guess the section intended in the post.
5. The first section missed a title so I added one.

I'll try and do the next one this week.
