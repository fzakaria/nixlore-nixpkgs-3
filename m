From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 18 Feb 2020 09:02:01 +0000
Message-ID: <80379.c587351449@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587351449
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#80388 worked, now it's a pytest-timeout test that's causing the failures: https://hydra.nixos.org/build/113080554/nixlog/46/tail
I'm not sure what's up here.

EDIT:

I can't reproduce it with `pkgsi686Linux.python3Packages.pytest-timeout`
