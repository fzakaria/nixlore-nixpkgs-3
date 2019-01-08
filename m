From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.entrypoints: 0.2.3 -> 0.3
Date: Tue, 08 Jan 2019 08:34:05 +0000
Message-ID: <53593.c452215508@nixpkgs.nixlore.dev>
In-Reply-To: <53593@nixpkgs.nixlore.dev>
References: <53593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53593#issuecomment-452215508
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we can keep it open as WIP. It's not likely to be merged anytime soon. 

We're going to have a huge challenge resolving dependencies considering the package set has grown significantly, and because plenty of packages are dropping Python 2 support, requiring different versions for 2 and 3.
