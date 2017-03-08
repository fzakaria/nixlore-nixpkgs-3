From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Move catch_conflicts.py into subdirectory
Date: Wed, 08 Mar 2017 09:14:38 +0000
Message-ID: <23600.c284988121@nixpkgs.nixlore.dev>
In-Reply-To: <23600@nixpkgs.nixlore.dev>
References: <23600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23600#issuecomment-284988121
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking this out. This is an interesting issue.

Another solution would be to copy the file into the build as is done with `run_setup.py` in `build-python-package-setuptools.nix`. In any case, whatever solution you pick, please explain in the code why its done like that since otherwise someone would likely change it again.
