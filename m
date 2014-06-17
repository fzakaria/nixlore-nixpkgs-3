From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux magic
Date: Tue, 17 Jun 2014 12:37:04 +0000
Message-ID: <2994.c46300764@nixpkgs.nixlore.dev>
In-Reply-To: <2994@nixpkgs.nixlore.dev>
References: <2994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2994#issuecomment-46300764
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other packages (stdenv, firefox) do work correctly, so it might be something specific to the Linux kernel. Maybe it's referencing `builtins.currentSystem` or so.
