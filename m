From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.unison: package doesn't build on NixOS 18.09
Date: Sun, 07 Oct 2018 20:36:21 +0000
Message-ID: <48018.c427684911@nixpkgs.nixlore.dev>
In-Reply-To: <48018@nixpkgs.nixlore.dev>
References: <48018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48018#issuecomment-427684911
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `unison`, which uses OCaml 4.05, instead of `ocamlPackages.unison` works.
I'm leaving this issue open because I think it's still worth upgrading.
