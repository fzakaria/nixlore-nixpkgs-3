From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: libgcc_s.so.1 must be installed for pthread_cancel to work
Date: Sat, 18 May 2013 12:46:55 +0000
Message-ID: <542.c18100465@nixpkgs.nixlore.dev>
In-Reply-To: <542@nixpkgs.nixlore.dev>
References: <542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542#issuecomment-18100465
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but ${stdenv.gcc.gcc}/lib is added to RPATH, and patchelf is disabled.
