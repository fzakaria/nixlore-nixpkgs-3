From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python-gnutls fixed + various new python libraries
Date: Fri, 03 Jun 2016 19:34:37 +0000
Message-ID: <15949.c223673242@nixpkgs.nixlore.dev>
In-Reply-To: <15949@nixpkgs.nixlore.dev>
References: <15949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15949#issuecomment-223673242
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests of `attrs` fail with Python 3.5. They need pytest. Likely you also need to invoke pytest. Please test all packages with all interpreters.

Also, since it's going to need some more work, can you also prepend the commit names with `pythonPackages.`.
