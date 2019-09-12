From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `No module named 'pkg_resources'` when importing Z3
Date: Thu, 12 Sep 2019 18:51:23 +0000
Message-ID: <68606.c530957655@nixpkgs.nixlore.dev>
In-Reply-To: <68606@nixpkgs.nixlore.dev>
References: <68606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68606#issuecomment-530957655
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmmmh, ok. Not sure I understand what this implies...

I am not too familiar with `toPythonModule`, used in [pkgs/top-level/python-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L6199-L6201).

Should the python package for Z3 be rewritten to use `buildPythonPackage`?
