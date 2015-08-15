From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-cryptography is failing to build
Date: Sat, 15 Aug 2015 19:27:28 +0000
Message-ID: <9261.c131430936@nixpkgs.nixlore.dev>
In-Reply-To: <9261@nixpkgs.nixlore.dev>
References: <9261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9261#issuecomment-131430936
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, if I apply the change revving the py package to 1.4.30 that's linked above, I _still_ get an error in the cryptography test suite, though it seems to be an actual issue with the cryptography package.
