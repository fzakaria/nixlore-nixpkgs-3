From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: deb is out of date and gives 404 not found
Date: Thu, 30 Jul 2015 17:48:24 +0000
Message-ID: <9021.c126415641@nixpkgs.nixlore.dev>
In-Reply-To: <9021@nixpkgs.nixlore.dev>
References: <9021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9021#issuecomment-126415641
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, going to add a few more mirrors. I initially used http://95.31.35.30/ and http://mirror.pcbeta.com/ not only because the "current" URL isn't stable but also because they remove the older `.deb`s from the upstream location whenever there is a new version available.
