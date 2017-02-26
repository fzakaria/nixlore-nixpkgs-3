From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc linking issues
Date: Sun, 26 Feb 2017 20:20:32 +0000
Message-ID: <23203.c282584081@nixpkgs.nixlore.dev>
In-Reply-To: <23203@nixpkgs.nixlore.dev>
References: <23203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23203#issuecomment-282584081
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange.  Are you doing something with `LD_LIBRARY_PATH` or `LD_PRELOAD`?  I don't understand why adding `glibc` to `systemPackages` should change anything.
