From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml4.06.1-re2-0.11.0 installation fails on macOS
Date: Wed, 27 Mar 2019 08:28:34 +0000
Message-ID: <58178.c477034679@nixpkgs.nixlore.dev>
In-Reply-To: <58178@nixpkgs.nixlore.dev>
References: <58178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58178#issuecomment-477034679
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by “Nix has `g++`”? There is no `g++` in the build environment of `re2`, unless you put it there *explicitely*.
