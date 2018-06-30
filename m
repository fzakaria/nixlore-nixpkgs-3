From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to run 32 bit programs on NixOS
Date: Sat, 30 Jun 2018 06:51:10 +0000
Message-ID: <42804.c401522114@nixpkgs.nixlore.dev>
In-Reply-To: <42804@nixpkgs.nixlore.dev>
References: <42804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42804#issuecomment-401522114
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but AFAIK `steam-run` is the only package that provides a fairly complete FHS for 32-bit programs.
I made this "issue" for someone who might be trying out NixOS and needs to be able to run some 32-bit custom program that they have not compiled without a lot of nix magic.
