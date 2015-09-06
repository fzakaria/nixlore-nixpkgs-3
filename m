From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxPython: 3.0.0.0 -> 3.0.2.0 & refactor to use buildPythonPackage
Date: Sun, 06 Sep 2015 15:16:14 +0000
Message-ID: <9665.c138092291@nixpkgs.nixlore.dev>
In-Reply-To: <9665@nixpkgs.nixlore.dev>
References: <9665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9665#issuecomment-138092291
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comments. I have removed the redundant `openglSupport` attribute.

Concerning `callPackage`, I’ve taken inspiration from the `gnutls` package (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6527). The derivation still use `callPackage`, but in the files `2.8.nix` and `3.0.nix`.
