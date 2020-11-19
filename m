From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix cross-compilation of extension modules
Date: Thu, 19 Nov 2020 21:11:32 +0000
Message-ID: <53320.c730639454@nixpkgs.nixlore.dev>
In-Reply-To: <53320@nixpkgs.nixlore.dev>
References: <53320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53320#issuecomment-730639454
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this fixed with #98915 and #104135. Let's see until we find more needs to be done :smile:

Note pybind11 does not yet cross-compile, other than that all the packages I tried that have extension modules build.
