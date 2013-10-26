From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/cups update
Date: Sat, 26 Oct 2013 19:19:14 +0000
Message-ID: <1120.c27153550@nixpkgs.nixlore.dev>
In-Reply-To: <1120@nixpkgs.nixlore.dev>
References: <1120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1120#issuecomment-27153550
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like you calling it "experimental'. Creating a third "open issue" wiki page discussing all views would be the way to go. I agree that there are different views on this topic. Good old news: Its trivial to rewrite. If you look closely at the commit there are still many things to be fixed. Eg printing .ps files does not work. There is an open question whether we want to support both versions till we know that the knew one pleases everyone and all use cases etc. The perfect solution would introduce /etc/cups and /etc/cups-new so that you can switch easily. So there is much more to discuss than just "versionedDerivation" which really is handy if you want try many versions fast. So consider assisting with those additional topics, too.
