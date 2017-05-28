From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: strongswan depends on GCC
Date: Sun, 28 May 2017 15:01:50 +0000
Message-ID: <26159.c304520423@nixpkgs.nixlore.dev>
In-Reply-To: <26159@nixpkgs.nixlore.dev>
References: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159#issuecomment-304520423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-lgcc_s` only adds `${gcc.lib}` which is < 5 MB.  EDIT: we also have this one in glibc.out.
