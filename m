From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider lld as linker on ELF (Linux)
Date: Mon, 07 Aug 2017 20:57:31 +0000
Message-ID: <27951.c320778520@nixpkgs.nixlore.dev>
In-Reply-To: <27951@nixpkgs.nixlore.dev>
References: <27951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27951#issuecomment-320778520
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (and more LLVM-based tools in general) might also make cross-compilation more pleasant, cc @Ericson2314 

I'd also love to see `lld` for Mach-O files on Darwin but it's less clear to me how mature it is in that space. We already use LLVM for everything else there, so it wouldn't be too far off.
