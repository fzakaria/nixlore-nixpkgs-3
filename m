From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyfinder has no binaries
Date: Wed, 16 Jan 2019 15:27:53 +0000
Message-ID: <18475.c454820129@nixpkgs.nixlore.dev>
In-Reply-To: <18475@nixpkgs.nixlore.dev>
References: <18475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18475#issuecomment-454820129
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on unstable:
`nix-shell -p keyfinder`
There is no `keyfinder` binary but `KeyFinder` exists. I think the `grep` was just missing `-i`.

ping @michalrus
