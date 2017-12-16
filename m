From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Sat, 16 Dec 2017 09:46:43 +0000
Message-ID: <25178.c352172863@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-352172863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so you propose to handle libc change like cross-compilation.  I expect that will be more practical when having more dependencies...
