From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Thu, 02 Feb 2017 10:09:32 +0000
Message-ID: <22311.c276916914@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276916914
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that you can add non-Python packages to python.withPackages and it will add them to that environment, no need to symlink twice.

Actually, if you would do that, you wouldn't get any collisions.
