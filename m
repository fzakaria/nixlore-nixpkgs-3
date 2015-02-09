From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs regressions on stable kernels
Date: Mon, 09 Feb 2015 16:58:03 +0000
Message-ID: <6231.c73545212@nixpkgs.nixlore.dev>
In-Reply-To: <6231@nixpkgs.nixlore.dev>
References: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231#issuecomment-73545212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be connected to LVM, e.g. both changesets port this commit http://kernel.opensuse.org/cgit/kernel/commit/?id=9b1cc9f251affdd27f29fe46d0989ba76c33faf6. To solve this, someone will probably have to find the offending commit and test that it really introduces the error.
