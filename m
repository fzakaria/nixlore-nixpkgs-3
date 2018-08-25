From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC Python 3 Support
Date: Sat, 25 Aug 2018 09:48:37 +0000
Message-ID: <45619.c415957405@nixpkgs.nixlore.dev>
In-Reply-To: <45619@nixpkgs.nixlore.dev>
References: <45619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45619#issuecomment-415957405
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should move bcc to python-packages.nix so that one can call it with python3Packages.bcc (and keep an alias in all-packages.nix so that it doesn't break user config)
