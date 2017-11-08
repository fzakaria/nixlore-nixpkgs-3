From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.4"
Date: Wed, 08 Nov 2017 23:39:24 +0000
Message-ID: <31368.c342998512@nixpkgs.nixlore.dev>
In-Reply-To: <31368@nixpkgs.nixlore.dev>
References: <31368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31368#issuecomment-342998512
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was ok to revert my PR while we figure out what should be done, as it was indeed introducing more build failures than there is already.

> Let's just remove Coq 8.3 and 8.4... Then we can bring back the updated packages.

+1

> Note that there does seem to be something called verasco that depends on Coq 8.4

Yes, but I believe verasco is not maintained anymore. @vbgl can say more as he is one of the authors. I expect other unmaintained packages will have to go away at the same time.
