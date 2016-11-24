From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R has a large number of superfluous dependencies.
Date: Thu, 24 Nov 2016 20:56:47 +0000
Message-ID: <20695.c262843745@nixpkgs.nixlore.dev>
In-Reply-To: <20695@nixpkgs.nixlore.dev>
References: <20695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20695#issuecomment-262843745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally the R derivation would make these features optional, and I would expect them to be switched off by  default.

That would be up to the maintainer. If it is generally expected, that all those packages are needed for producing a proper R, then they would be enabled by default.

Even so, we might want to use multiple outputs, putting those files that are needed for, say, X11, in a separate output.
