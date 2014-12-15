From: "prikhi" <prikhi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Mezzanine, a Django CMS
Date: Mon, 15 Dec 2014 18:52:36 +0000
Message-ID: <5341.c67044437@nixpkgs.nixlore.dev>
In-Reply-To: <5341@nixpkgs.nixlore.dev>
References: <5341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5341#issuecomment-67044437
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was able to build mezzanine accross all platforms, but I was wondering about other packages that depend on the existing packages that got upgraded(like oauthlib and html5).

In actuality, there were only a handful of packages that depend on them so I just manually built the packages that depend on oauthlib, requests_oauthlib and html5lib like you said. It just seemed like it'd be a pain in the ass when upgrading a package that many packages depend on, and I was wondering if there was a better way.
