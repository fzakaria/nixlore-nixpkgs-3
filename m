From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Sun, 02 Mar 2014 10:12:56 +0000
Message-ID: <1840.c36450604@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-36450604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I collected some simple changes that should IMO be merged too, as I think them safe stdenv-changing stuff https://github.com/vcunat/nixpkgs/compare/NixOS:glibc-2.19...p%2Fstdenv.

There are a few other updates that might be more dangerous, such as bash-4.3 or #1434.
[bash-4.3] http://git.savannah.gnu.org/cgit/bash.git/tree/NEWS?id=ac50fbac377e32b98d2de396f016ea81e8ee9961
