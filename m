From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 10:19:39 +0000
Message-ID: <19965.c257083541@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257083541
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further splitting openssl-bin to two outputs would seem confusing to me &ndash; the current convention is that if `pkg.bin` exists, it contains all the executables intended for users.
