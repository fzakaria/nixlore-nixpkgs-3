From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `python setup.py test` is deprecated
Date: Sun, 30 May 2021 09:11:32 +0000
Message-ID: <71897.c850967468@nixpkgs.nixlore.dev>
In-Reply-To: <71897@nixpkgs.nixlore.dev>
References: <71897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71897#issuecomment-850967468
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've seen (very subjective), most packages are moving to either tox or pytest (without tox). The choice should be detectable with a few checks in the default checkPhase. For all others we could omit a warning requesting customization of the checkPhase.
