From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools-scm was unable to detect version
Date: Sun, 27 May 2018 13:41:10 +0000
Message-ID: <41136.c392331891@nixpkgs.nixlore.dev>
In-Reply-To: <41136@nixpkgs.nixlore.dev>
References: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136#issuecomment-392331891
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like I had to add git as a buildinput too.

I realized the ns3 python bindings package was broken, but to fix it I need a feature which is not available in the pypi version, only the github one. I can wait for the feature to be on pypi before sending a PR but I wanted to confirm it worked first.

Closing since I was able to get rid of the error. Thanks for the advice !
