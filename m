From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory
Date: Sun, 29 Nov 2015 07:11:49 +0000
Message-ID: <11331.c160388243@nixpkgs.nixlore.dev>
In-Reply-To: <11331@nixpkgs.nixlore.dev>
References: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331#issuecomment-160388243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be some nix bug when using these less common options, I don't know. I suppose you're sure that when you clean `/tmp/nix-*`, they re-appear and aren't deleted? Even `--keep-failed` should only keep the build directories of failed derivations.
