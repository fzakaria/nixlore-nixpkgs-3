From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Fri, 15 Jan 2016 16:36:28 +0000
Message-ID: <10983.c172009193@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-172009193
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as I had closed this issue a segfault occurred again, this time with Python 3.4
I will have a look whether using Atlas instead resolves this issue. The upcoming scipy 0.17 also fails with OpenBlas.
