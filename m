From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam does not work
Date: Sat, 14 Jul 2018 14:09:30 +0000
Message-ID: <43512.c405025999@nixpkgs.nixlore.dev>
In-Reply-To: <43512@nixpkgs.nixlore.dev>
References: <43512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43512#issuecomment-405025999
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know your issue is solved. That variable is set when you input `findlib` in a nix shell.

I would recommend not to mix OCaml libraries installed using `opam` and with the ones from `nixpkgs`.

May I ask why do you need `labltk` and if you think it should be added to nixpkgs?
