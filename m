From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sphinx dependency interferes with local, non-installed sphinxcontrib packages
Date: Tue, 12 Sep 2017 20:18:47 +0000
Message-ID: <29260.c328972347@nixpkgs.nixlore.dev>
In-Reply-To: <29260@nixpkgs.nixlore.dev>
References: <29260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29260#issuecomment-328972347
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what you describe this would seem to me entirely an upstream issue (CPython/Setuptools) and would have nothing to do with Nixpkgs. Do you agree? If yes, then we can close this issue. In any case, thank you for the extensive issue description. There's always *something* going on with namespace packages...
