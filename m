From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsamplerate, libdvdcss: fix darwin build
Date: Sun, 02 Oct 2016 00:37:43 +0000
Message-ID: <14534.c250946416@nixpkgs.nixlore.dev>
In-Reply-To: <14534@nixpkgs.nixlore.dev>
References: <14534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14534#issuecomment-250946416
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @FRidh!

It looks like libsamplerate has been fixed on darwin separately already in e2fdd74a41fb8859f72e4f26636df79b046caee5. I removed the commit which did basically that same thing in this branch.

I rebased the libdvdcss commit onto current master. A local darwin build after the rebase seems to still work.
