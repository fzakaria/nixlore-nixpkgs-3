From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: Allow specification of dependencies
Date: Wed, 24 Apr 2019 13:10:08 +0000
Message-ID: <56840.c486222091@nixpkgs.nixlore.dev>
In-Reply-To: <56840@nixpkgs.nixlore.dev>
References: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840#issuecomment-486222091
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are looking to add external dependencies for some of the texlive packages (#55933, #59537). These special cases should be relatively rare. At the same time there will be much more interdependencies between the texlive packages. We are talking thousands of packages here. Where do we get that information from?
