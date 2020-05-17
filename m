From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 17 May 2020 05:27:38 +0000
Message-ID: <77714.c629745716@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-629745716
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress!

I set the `checkPhase` to the script invocation found in [ci.sh](https://github.com/python-pillow/Pillow/blob/a995cc094f887d0c8045203427f52404a5521dd3/.ci/test.sh#L5) and tests seem to be working now. 

However, I currently do not have access to a computer with enough HDD space for a `nixpkgs-review`, and plan on running one ASAP.

_Hopefully_ this will let me get a full run and I can list which packages actually need to be addressed.
