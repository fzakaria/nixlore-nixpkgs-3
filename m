From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba: reduce bloat by linking dynamically
Date: Thu, 16 Feb 2017 15:39:47 +0000
Message-ID: <110.c280365657@nixpkgs.nixlore.dev>
In-Reply-To: <110@nixpkgs.nixlore.dev>
References: <110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110#issuecomment-280365657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might still be possible to improve.  I suspect many reverse dependencies use mainly the libraries, so the ~13 MB in `bin/` might be nice to split, for example (half of it is due to `smbtorture`, too :).
