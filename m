From: "jamii" <jamii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unixODBC drivers for sqlite seem to be broken
Date: Mon, 18 Nov 2019 19:23:03 +0000
Message-ID: <73258.c555168975@nixpkgs.nixlore.dev>
In-Reply-To: <73258@nixpkgs.nixlore.dev>
References: <73258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73258#issuecomment-555168975
X-GitHub-Login: jamii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unsatisfying though...

I found that when I build it against the mariadb-connector-c subrepo it works fine, but when I build it against the mariadb-connector-c (libmysqlclient) from the nix store it breaks. I've checked the versions are the same for both. I can't figure out what it does differently.
