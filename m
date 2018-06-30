From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to run 32 bit programs on NixOS
Date: Sat, 30 Jun 2018 08:05:17 +0000
Message-ID: <42804.c401525623@nixpkgs.nixlore.dev>
In-Reply-To: <42804@nixpkgs.nixlore.dev>
References: <42804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42804#issuecomment-401525623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On many places you can switch via the `pkgsi686Linux` attribute or `--argstr system i686-linux`, but if you want a FHS-like environment, there's only the steam-related code so far AFAIK.
