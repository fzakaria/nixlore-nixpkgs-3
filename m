From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36.pkgs.simplejson build fails on macOS
Date: Sun, 28 May 2017 09:26:27 +0000
Message-ID: <26171.c304502797@nixpkgs.nixlore.dev>
In-Reply-To: <26171@nixpkgs.nixlore.dev>
References: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171#issuecomment-304502797
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can imagine upstream doesn't test on Darwin as much. I recommend you report the issues upstream. For here in Nixpkgs you could
- report the issues and, even better, try to fix them
- discuss with Darwin maintainers about possibly disabling tests altogether, though that should be an absolute last resort.
