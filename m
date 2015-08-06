From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages tornado: 4.1 -> 4.2.1
Date: Thu, 06 Aug 2015 16:41:51 +0000
Message-ID: <9127.c128434116@nixpkgs.nixlore.dev>
In-Reply-To: <9127@nixpkgs.nixlore.dev>
References: <9127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9127#issuecomment-128434116
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and installed the package with Python 2.7 and 3.4. I didn't run `nox-review wip` because it would compile a lot.

@lethalman I removed `doCheck = false` because I couldn't find in neither the code nor in the log a reason for why it was set to false, and the package seems to build and install fine.
