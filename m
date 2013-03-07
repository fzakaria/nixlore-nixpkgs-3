From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure stdenv-updates works in mips+arm
Date: Thu, 07 Mar 2013 15:13:21 +0000
Message-ID: <235.c14565641@nixpkgs.nixlore.dev>
In-Reply-To: <235@nixpkgs.nixlore.dev>
References: <235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235#issuecomment-14565641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe on linux-x86\* it builds practically as many packages as master. I still see some random build failures, e.g. for gcc-4.7 (probably parallelism issue). I've been using it system-wide for over two weeks now without any stdenv-updates-specific issues (on linux-x86_64

Coreutils got updated now, but that IMO won't change much from our point of view.
