From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.z3-solver: init at 4.8.5.0
Date: Fri, 15 Nov 2019 16:17:31 +0000
Message-ID: <68430.c554425812@nixpkgs.nixlore.dev>
In-Reply-To: <68430@nixpkgs.nixlore.dev>
References: <68430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68430#issuecomment-554425812
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Not anytime soon.

Z3 is already present, but some developpers behind `angr` host a specific package on PyPi.
Not willing to inverstigate further what the differences are (and if the current Z3 in `nixpkgs` is up to the job) for now.

Closing, will re-open if I ever want to dig into this.
