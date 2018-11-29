From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 19:24:54 +0000
Message-ID: <51179.c442960930@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-442960930
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Additionally I'm seeing `Ran 0 tests in 0.000s` in the output when building `boltons`.
> > So I don't think tests are being ran.
> 
> The version of `boltons` on PyPI doesn't include any tests (or the requirements file required to even run the test command).

It would be preferred, in this case, to use the github repo, which will have tests.
Using `fetchFromGitHub`.
