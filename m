From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 13:14:46 +0000
Message-ID: <12123.c168674221@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168674221
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It breaks nix-env's horrible version parsing, which looks at the last hyphen in the name string.

That's not what the version parsing is like. It breaks at _the first hyphen followed by a non-letter_. For docs see [nix manual's section on nix-env](http://nixos.org/nix/manual/#sec-nix-env), part `--upgrade` / versions.
