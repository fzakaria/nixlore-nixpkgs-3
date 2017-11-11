From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-reportlab-3.2.0 fails to compile due to missing art_lgpl_2 lib
Date: Sat, 11 Nov 2017 12:00:12 +0000
Message-ID: <31513.c343659832@nixpkgs.nixlore.dev>
In-Reply-To: <31513@nixpkgs.nixlore.dev>
References: <31513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31513#issuecomment-343659832
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building I noticed there are impurities as it tries to retrieve things from the web. This package may need a bit of work to prevent impurities if a sandbox cannot be used to build it.
