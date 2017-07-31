From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModuleNotFoundError when attempting to override attributes of buildPythonApplication
Date: Mon, 31 Jul 2017 07:16:03 +0000
Message-ID: <27769.c318988129@nixpkgs.nixlore.dev>
In-Reply-To: <27769@nixpkgs.nixlore.dev>
References: <27769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27769#issuecomment-318988129
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if I should open a different issue for this, but this snippet doesn't work at all https://nixos.org/nixpkgs/manual/#how-to-override-a-python-package

- That snippet is for Python libraries in `python-packages.nix`. Its not for *every* Python package (that includes applications) in Nixpkgs
- It indeed needs to be updated because we now have the expression in a separate file. Its a known issue.

Issue is solved so closing.
