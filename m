From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs-to-git fails to build
Date: Mon, 08 Feb 2016 11:36:22 +0000
Message-ID: <12870.c181328214@nixpkgs.nixlore.dev>
In-Reply-To: <12870@nixpkgs.nixlore.dev>
References: <12870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12870#issuecomment-181328214
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a problem in ruby, probably not locating the `iconv` program. It's now located on `${glibc.bin}/bin/iconv`.
