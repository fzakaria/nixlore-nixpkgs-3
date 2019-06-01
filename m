From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.gcovr: Fix build
Date: Sat, 01 Jun 2019 15:37:41 +0000
Message-ID: <56851.c497954473@nixpkgs.nixlore.dev>
In-Reply-To: <56851@nixpkgs.nixlore.dev>
References: <56851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56851#issuecomment-497954473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Sorry for the late reply. Did fixup the suggestions that you made. I tried switching to the github source for the tests, finally could make it work by disabling hardening flags and using gcc5 + some manual patching. Since the tests highly depend on the gcc version I figured it wasn't really worth the maintenance effort on our side.

Indeed that is true. We can wait for upstream for that.

Thanks for completing this :sparkles: 
I've looked over the diff and it looks good, everything builds too.
