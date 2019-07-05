From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beets` does not build due to pytest build failure
Date: Fri, 05 Jul 2019 12:19:28 +0000
Message-ID: <64339.c508740571@nixpkgs.nixlore.dev>
In-Reply-To: <64339@nixpkgs.nixlore.dev>
References: <64339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64339#issuecomment-508740571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be getting rid of `pytest_3`, so ideally the solution here updates Beets so it uses the current `pytest`.
