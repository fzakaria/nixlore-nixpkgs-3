From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: don't build from sources
Date: Fri, 21 Feb 2020 16:19:16 +0000
Message-ID: <80370.c589724259@nixpkgs.nixlore.dev>
In-Reply-To: <80370@nixpkgs.nixlore.dev>
References: <80370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80370#issuecomment-589724259
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27
> I stopped rambox 0.7.3 (from a fairly recent release-20.03) and ran ./result/bin/rambox after building it on your branch. The program worked fine, however all of my tabs were gone. After stopping this rambox process and reopening the one I installed globally, the tabs reappeared. Do you know if this is somehow related to the environment rambox is started in or an actual regression of your patch? In case of the latter it would be awesome if you could either try to find a fix or document this in the release notes at least.

Can't reproduce. Do you use auth0?
