From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stellarium broken?
Date: Wed, 02 Mar 2016 18:31:36 +0000
Message-ID: <13582.c191361584@nixpkgs.nixlore.dev>
In-Reply-To: <13582@nixpkgs.nixlore.dev>
References: <13582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13582#issuecomment-191361584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current nixos-unstable 40c586b7c I'm getting a different error:

> QProcess: Destroyed while process ("lspci") is still running.

and it ends with sigabrt instead of segfault. /cc maintainer @peti.
