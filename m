From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-matplotlib: optionally install tests
Date: Fri, 08 Jan 2016 21:10:52 +0000
Message-ID: <12218.c170124392@nixpkgs.nixlore.dev>
In-Reply-To: <12218@nixpkgs.nixlore.dev>
References: <12218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12218#issuecomment-170124392
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I won't have the time and energy to do a general solution to this. Honestly I don't know enough about Python or Python packaging to even tell whether I could make a general solution :-)

In any case, the proposed patch does not prevent the tests from being run when building the package. It only prevents the test suite (and in particular the large baseline image set) from being installed into the Nix store. Another solution might be the one I see Debian takes, they seem to install the test suite but omit the images.
