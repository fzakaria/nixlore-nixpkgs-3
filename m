From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hmatrix: broken libgfortran linkage
Date: Mon, 13 Nov 2017 14:46:14 +0000
Message-ID: <30867.c343940648@nixpkgs.nixlore.dev>
In-Reply-To: <30867@nixpkgs.nixlore.dev>
References: <30867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30867#issuecomment-343940648
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience the same problem using `stack/nix` setup. My project is minimal, it depends on `base` and `hmatrix` only and doesn't contain any (almost) logic at all. Though `stack build` works, but `stack ghci` fails with the same as PR author had shared. Adding `gfortran` to `packages` section of `stack.yaml` doesn't help.
