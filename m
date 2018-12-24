From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09: python.pkgs.pip 18.1 breaks pipenv before 2018.10.9
Date: Mon, 24 Dec 2018 13:58:00 +0000
Message-ID: <51970.c449737362@nixpkgs.nixlore.dev>
In-Reply-To: <51970@nixpkgs.nixlore.dev>
References: <51970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51970#issuecomment-449737362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Python 3.7 support primarily. 

Packages should not depend on `pip` internals, but `pipenv` does. We could backport a newer version of it.
