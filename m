From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2Packages: pathlib2, ipython (as a reverse-dependency) fail to build
Date: Mon, 26 Feb 2018 11:01:04 +0000
Message-ID: <35664.c368464593@nixpkgs.nixlore.dev>
In-Reply-To: <35664@nixpkgs.nixlore.dev>
References: <35664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35664#issuecomment-368464593
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the specific test is the preferred solution. Yep, sed or substituteInPlace.
