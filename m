From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mechanize: 0.2.5 -> 0.3.5
Date: Fri, 07 Jul 2017 00:27:14 +0000
Message-ID: <27191.c313554743@nixpkgs.nixlore.dev>
In-Reply-To: <27191@nixpkgs.nixlore.dev>
References: <27191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27191#issuecomment-313554743
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that worked. There's some sort of build failure for weboob on darwin, but I don't have any way to test that (and it looks like it was broken anyway, and is not related to mechanize or html5lib).
