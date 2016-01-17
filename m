From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urlwatch: username:password@url domains do not work
Date: Sun, 17 Jan 2016 21:24:20 +0000
Message-ID: <12021.c172384589@nixpkgs.nixlore.dev>
In-Reply-To: <12021@nixpkgs.nixlore.dev>
References: <12021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12021#issuecomment-172384589
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/12445 bumps urlwatch to 2.0, which has dropped Python 2 support. It is still unable to fetch URLs with embedded username and password (https://github.com/thp/urlwatch/pull/31), but I think we can close the issue here as it is not related to nixpkgs.
