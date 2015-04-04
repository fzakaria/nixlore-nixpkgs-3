From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless warnings like File format not recognized
Date: Sat, 04 Apr 2015 21:11:46 +0000
Message-ID: <7166.c89668677@nixpkgs.nixlore.dev>
In-Reply-To: <7166@nixpkgs.nixlore.dev>
References: <7166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7166#issuecomment-89668677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might exclude files that start with a shebang (just check the fist two bytes). I'm not certain it would catch all cases, but AFAIK we either have ELF executables or shebanged scripts.
