From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.typing: 3.6.6 -> 3.7.4
Date: Sat, 17 Aug 2019 07:50:59 +0000
Message-ID: <66678.c522214523@nixpkgs.nixlore.dev>
In-Reply-To: <66678@nixpkgs.nixlore.dev>
References: <66678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66678#issuecomment-522214523
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised to see that `typing` causes so many rebuilds. But it is a dependency of `sphinx` nowadays for it to document type hints I suppose. If it builds it can go in `staging`. Unless it breaks `sphinx` that is.
