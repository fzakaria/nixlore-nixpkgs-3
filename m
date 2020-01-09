From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update Firefox to 72.0.1, Firefox ESR to 68.4.1 to fix a security vulnerability exploited in the wild (CVE-2019-17026)
Date: Thu, 09 Jan 2020 16:55:55 +0000
Message-ID: <77361.c572653905@nixpkgs.nixlore.dev>
In-Reply-To: <77361@nixpkgs.nixlore.dev>
References: <77361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77361#issuecomment-572653905
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed in both master and 19.09.

19.03 is already out of support for some time - I assume many other security fixes didn't land in there.

I strongly recommend against still using it. If it absolutely needs to be, I'd propose fetching firefox from a 19.09 nixpkgs.
