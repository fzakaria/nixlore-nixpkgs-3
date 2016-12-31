From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.html5lib: revert the update
Date: Sat, 31 Dec 2016 12:06:39 +0000
Message-ID: <21544.c269862196@nixpkgs.nixlore.dev>
In-Reply-To: <21544@nixpkgs.nixlore.dev>
References: <21544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21544#issuecomment-269862196
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a security perspective, the reported CVEs seem slightly contrived.

It is probably fixed in 0.99999999 which is older than our `0.999999999`.

Are there other known broken applications? Seems all the ones people have had issues with have been fixed with an update. Could we revert on stable and leave unstable?
