From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: use python3
Date: Wed, 23 Oct 2019 07:50:11 +0000
Message-ID: <71742.c545316448@nixpkgs.nixlore.dev>
In-Reply-To: <71742@nixpkgs.nixlore.dev>
References: <71742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71742#issuecomment-545316448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage is still being ported to Python 3. While parts of it work, not everything functions. If at this point Twisted is what is breaking Sage, then I think we can try and enable it again for Python 2.

cc @timokau
