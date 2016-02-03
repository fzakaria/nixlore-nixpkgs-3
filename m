From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bzip2 package doesn't produce libbz2.dylib on darwin
Date: Wed, 03 Feb 2016 10:52:53 +0000
Message-ID: <6504.c179161456@nixpkgs.nixlore.dev>
In-Reply-To: <6504@nixpkgs.nixlore.dev>
References: <6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6504#issuecomment-179161456
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, Gentoo is probably the best shot: https://gitweb.gentoo.org/repo/proj/prefix.git/tree/app-arch/bzip2/files/bzip2-1.0.6-Makefile-libbz2_dylib (Note: I'm unable to test Darwin stuff.)
