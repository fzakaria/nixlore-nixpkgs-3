From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3.14 requires new fontconfig
Date: Tue, 23 Sep 2014 13:41:24 +0000
Message-ID: <4232.c56520818@nixpkgs.nixlore.dev>
In-Reply-To: <4232@nixpkgs.nixlore.dev>
References: <4232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4232#issuecomment-56520818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well, this is a nightmare. Just updating it should not be a problem, but systems with mixed versions behave very bad (including any non-nixos usage). The problem should be well-explained in #2050.

I have patches that were supposed to fix the problems, but they don't work and I couldn't find out why (so I laid it to rest ATM). The branch is topgit-style, pushed on https://github.com/vcunat/nixpkgs/tree/v/fonts.
