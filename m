From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.18 -> 1.19
Date: Sun, 05 Feb 2017 14:58:50 +0000
Message-ID: <22416.c277524996@nixpkgs.nixlore.dev>
In-Reply-To: <22416@nixpkgs.nixlore.dev>
References: <22416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22416#issuecomment-277524996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged, but now I see this destroyed IDN support. It would now require a [different version](https://www.gnu.org/software/libidn/libidn2/manual/libidn2.html) of libidn, and we don't have that in nixpkgs yet.

Also /cc maintainer @fpletz.  BTW, libpsl isn't detected for some reason, and there are some other libs we might like to use (zlib, pcre, uuid).
