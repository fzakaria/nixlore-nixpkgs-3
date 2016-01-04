From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 13:16:17 +0000
Message-ID: <12123.c168674421@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168674421
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, didn't realize that, thanks! Still horrible to have it parse at all,
but a bit better than I though :)

On Mon, Jan 4, 2016 at 8:14 AM, Vladimír Čunát notifications@github.com
wrote:

> It breaks nix-env's horrible version parsing, which looks at the last
> hyphen in the name string.
> 
> That's not what the version parsing is like. It breaks at _the first
> hyphen followed by a non-letter_. For docs see nix manual's section on
> nix-env http://nixos.org/nix/manual/#sec-nix-env, part --upgrade /
> versions.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168674221.
