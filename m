From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 18:56:47 +0000
Message-ID: <60198.c486796779@nixpkgs.nixlore.dev>
In-Reply-To: <60198@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#issuecomment-486796779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at the repos and it doesn't seem that any of them use odd versions to indicate unstable. I'm not actually sure it's so common that it should be the default policy for us.

I would say about 90% of packages hosted on GNOME servers, the packages with `updateScript` should have a correct version policy set so `grep`ing nixpkgs can give you pretty acurate image.

> However I noticed that some of the packages have been abandoned for quite a while and aren't used anymore - I'll probably remove them in another PR or start a discussion in an issue.

At least glabels and ekiga have a new major release in the works. opal will probably be updated with ekiga.

Maybe we can get rid of pangox-compat if nothing else depends on it.
