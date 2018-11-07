From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Wed, 07 Nov 2018 15:01:38 +0000
Message-ID: <49684.c436652276@nixpkgs.nixlore.dev>
In-Reply-To: <49684@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#issuecomment-436652276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have been not included in the list as ocamlPackages are not recursed.

```console
$ nix-shell -p acgtk -p eff -p flow -p fstar -p google-drive-ocamlfuse -p jackline -p libbap -p liquidsoap -p ocaml-top -p ocamlformat -p patdiff -p pyre -p reason -p satysfi -p stog -p trv -p virt-top
```
