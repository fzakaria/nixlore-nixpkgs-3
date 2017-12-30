From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.scikitlearn: Can't install on i686
Date: Sat, 30 Dec 2017 15:17:55 +0000
Message-ID: <33202.c354551332@nixpkgs.nixlore.dev>
In-Reply-To: <33202@nixpkgs.nixlore.dev>
References: <33202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33202#issuecomment-354551332
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @FRidh, we have decided to not have first-class support for i686-linux, but we always welcome patches fixing stuff :)

As mentioned sklearn might be working but pillow has test failures on i686, we'd welcome a patch fixing that!
