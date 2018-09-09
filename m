From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python urllib3 build cripples metadata
Date: Sun, 09 Sep 2018 06:16:12 +0000
Message-ID: <46318.c419693650@nixpkgs.nixlore.dev>
In-Reply-To: <46318@nixpkgs.nixlore.dev>
References: <46318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46318#issuecomment-419693650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not doing anything special in our build process regarding this, so if there's a bug, then it's most likely in `setuptools` or `wheel` during `bdist_wheel`.
