From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 16:37:40 +0000
Message-ID: <26805.c311113683@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-311113683
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin It's still a fair point :). Part of the problem is I'm often not sure how to split things up better, but definitely another is me writing some some big rewrite I've already planned in my head. As big as these PRs are, they do build on each other---but that just means to really understand them it would be easiest for someone who had reviewed every single one from the beginning!

I just tried to separate things out a little bit: I split out the docs, and the (imo boring) splicing change, so now it's the 4th commit that causes the infinite recursion. I could also make the 1st commit a separate PR from the rest---that one was indeed easier to review and so I got a bunch of great feedback.
