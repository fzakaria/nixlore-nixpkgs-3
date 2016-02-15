From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub config corrupted rendering system unbootable
Date: Mon, 15 Feb 2016 21:34:14 +0000
Message-ID: <12949.c184404328@nixpkgs.nixlore.dev>
In-Reply-To: <12949@nixpkgs.nixlore.dev>
References: <12949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-184404328
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't witnessed the issue first-hand, but @mdorman mentioned [here](https://github.com/NixOS/nixpkgs/issues/12949#issuecomment-183301807) about a bunch of Perl warnings shown. I think warnings in scripts like this should be treated seriously -- do we have something like `-Werror` for Perl?
