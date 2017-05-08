From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Mon, 08 May 2017 19:48:22 +0000
Message-ID: <25619.c299971309@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-299971309
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error of course shouldn't happen. I'm not using Darwin so I can't help you much further here.

In any case, `nix-env -i python2.7-pyside` is not a supported workflow for Python on Nix. Please read the Python section in the Nixpkgs to find out how to install a Python environment.
