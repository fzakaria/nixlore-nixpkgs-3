From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPython: drop python suffixes
Date: Fri, 22 Apr 2016 17:02:47 +0000
Message-ID: <14900.c213513573@nixpkgs.nixlore.dev>
In-Reply-To: <14900@nixpkgs.nixlore.dev>
References: <14900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14900#issuecomment-213513573
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that there would be a better regexp for this; couldn't we go more conservative and just add an option for a trailing 3? Or an arbitrary trailing number?

Also, I'd like to see the explanation you mention as a comment in the code; more documentation is more better IMO.
