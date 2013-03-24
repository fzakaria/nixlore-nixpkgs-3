From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Sun, 24 Mar 2013 11:11:53 +0000
Message-ID: <386.c15354787@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15354787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not possible as gdbm **depends** on perl, not the other way. Perl has only stdenv and fetchurl as dependencies (but is also contained in stdenv).
