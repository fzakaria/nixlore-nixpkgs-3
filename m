From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Tue, 13 Aug 2019 07:31:37 +0000
Message-ID: <66391.c520723200@nixpkgs.nixlore.dev>
In-Reply-To: <66391@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#issuecomment-520723200
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, it's to "prove" that the tests are being run against the installed module, rather than the directory-local source dir.

Please change into the tests directory then instead. That way the source won't get on `sys.path`.
