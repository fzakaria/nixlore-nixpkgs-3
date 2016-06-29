From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: applications are affected by PYTHONPATH
Date: Wed, 29 Jun 2016 16:12:58 +0000
Message-ID: <16591.c229406913@nixpkgs.nixlore.dev>
In-Reply-To: <16591@nixpkgs.nixlore.dev>
References: <16591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16591#issuecomment-229406913
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the thing is, if all nix does for setting up environments is creating env vars, its pretty much not delivering its promise

it should pretty much set up different trees of symlinks for different working environments
this one is the same reason why the tox package on nix is completely broken for example
