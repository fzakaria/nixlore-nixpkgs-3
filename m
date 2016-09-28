From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba (nmbd) 4.3.11 crashes
Date: Wed, 28 Sep 2016 22:04:23 +0000
Message-ID: <19013.c250314988@nixpkgs.nixlore.dev>
In-Reply-To: <19013@nixpkgs.nixlore.dev>
References: <19013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19013#issuecomment-250314988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, after reading the following posts, downgrading doesn't seem a good fix:
- https://www.spinics.net/lists/samba/msg136998.html
- https://bugs.gentoo.org/show_bug.cgi?id=592502#c10

In any case, we'll likely have to backport the solution to 16.09.
