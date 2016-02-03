From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bzip2 package doesn't produce libbz2.dylib on darwin
Date: Wed, 03 Feb 2016 10:47:58 +0000
Message-ID: <6504.c179160006@nixpkgs.nixlore.dev>
In-Reply-To: <6504@nixpkgs.nixlore.dev>
References: <6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6504#issuecomment-179160006
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know... perhaps the best one can do is to add a few commands by hand https://trac.macports.org/browser/trunk/dports/archivers/bzip2/files/patch-Makefile-dylib.diff
