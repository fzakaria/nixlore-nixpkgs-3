From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson does not run tests in buildPythonPackage
Date: Sun, 08 Sep 2019 18:18:57 +0000
Message-ID: <47390.c529228787@nixpkgs.nixlore.dev>
In-Reply-To: <47390@nixpkgs.nixlore.dev>
References: <47390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47390#issuecomment-529228787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we moved the `mesonCheckPhase` to `ninja`:

https://github.com/NixOS/nixpkgs/blob/1a1a7ed26652545dc6a2e2bd02f7812e1b37d196/pkgs/development/tools/build-managers/ninja/setup-hook.sh#L77

The issue should still be there.
