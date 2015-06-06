From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [new] Add apvlv pdf reader
Date: Sat, 06 Jun 2015 19:01:20 +0000
Message-ID: <8202.c109637913@nixpkgs.nixlore.dev>
In-Reply-To: <8202@nixpkgs.nixlore.dev>
References: <8202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8202#issuecomment-109637913
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> Why is the 0.1.5 release from https://github.com/naihe2010/apvlv/releases not being used? As I understand you went with the release listed on http://naihe2010.github.io/apvlv/ ; it's probably better to use the GitHub release as it seems more recent and such sites are often out of date.

[I tried with the latest release from github first](https://github.com/ardumont/nixpkgs/commit/612d9f69e1edf1f1b4b1d938fb26b7bbd896b248).
It compiles (with gtk3 and some other dependencies).
But it does not run correctly (freeze, or the window to open the file to open does simply not appear).

> Aside from that it looks good to me.

Cool.

> Not sure if the chmod is needed but I haven't checked.

I will double check.

Cheers,
