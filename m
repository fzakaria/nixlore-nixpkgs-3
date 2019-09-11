From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: danjgo-admin fails with "ModuleNotFoundError: No module named 'pkg_resources'"
Date: Wed, 11 Sep 2019 09:13:36 +0000
Message-ID: <68479.c530294707@nixpkgs.nixlore.dev>
In-Reply-To: <68479@nixpkgs.nixlore.dev>
References: <68479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68479#issuecomment-530294707
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/68314. `setuptools` is no longer implicitly included. Unfortunately this can only be detected at run-time
