From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.58.1 -> 2.58.2
Date: Wed, 26 Dec 2018 14:11:11 +0000
Message-ID: <52539.c449971823@nixpkgs.nixlore.dev>
In-Reply-To: <52539@nixpkgs.nixlore.dev>
References: <52539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52539#issuecomment-449971823
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A glib --argstr system i686-linux` fails on coreutils tests erroring out so the patch is pointless at the moment.
