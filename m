From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 10:28:34 +0000
Message-ID: <19965.c257083886@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257083886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Debian](https://packages.debian.org/jessie/amd64/openssl/filelist) and [Arch](https://www.archlinux.org/packages/core/x86_64/openssl/) include it; Fedora splits away [openssl-perl "output"](https://apps.fedoraproject.org/packages/openssl-perl/) that also contains some more utilities.
