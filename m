From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Sat, 17 Feb 2018 20:46:57 +0000
Message-ID: <31747.c366470228@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-366470228
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Oh, I see, it seems the build slave called "hydra" still has bad `/bin/sh`, as the build happened just two days ago.  @edolstra: is it easy to fix?~
