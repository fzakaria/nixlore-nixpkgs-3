From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Tue, 10 Feb 2015 17:42:29 +0000
Message-ID: <6206.c73745808@nixpkgs.nixlore.dev>
In-Reply-To: <6206@nixpkgs.nixlore.dev>
References: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206#issuecomment-73745808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. [in qt4](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-4.x/4.8/default.nix#L53) we patch several dlopen calls to use absolute paths.
