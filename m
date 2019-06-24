From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpilight: fix build error
Date: Mon, 24 Jun 2019 23:52:40 +0000
Message-ID: <63670.c505223548@nixpkgs.nixlore.dev>
In-Reply-To: <63670@nixpkgs.nixlore.dev>
References: <63670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63670#issuecomment-505223548
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked them to make this release :P (Before I saw your PR)

Yes, arch ignores the Makefile entirely. They seem to do that a lot. In this case it would be fine because the Makefile doesn't do a whole lot. But then we'd remove coupling from upstream and have to maintain it ourselves - which doesn't make it better.
