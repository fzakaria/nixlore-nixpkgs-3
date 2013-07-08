From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC versions to keep
Date: Mon, 08 Jul 2013 05:28:05 +0000
Message-ID: <699.c20586279@nixpkgs.nixlore.dev>
In-Reply-To: <699@nixpkgs.nixlore.dev>
References: <699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/699#issuecomment-20586279
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I knew about that... recent gcc versions seem to depend on exact versions of these libraries. Thanks for fixing, @jcumming.

As for 4.7, currently I didn't make fortran-4.8 compile (some strange c++ linking errors), but I hope we will solve that in time. EDIT: same for jdk.
