From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basemap: enabled
Date: Thu, 10 Dec 2015 09:41:27 +0000
Message-ID: <11578.c163555393@nixpkgs.nixlore.dev>
In-Reply-To: <11578@nixpkgs.nixlore.dev>
References: <11578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11578#issuecomment-163555393
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is only PyPy on which this doesn't work, then the right thing to write is `disabled = isPyPy`.
Often `isPyPy` is not explicitly mentioned, because certain dependencies (`numpy`) are already unavailable.
