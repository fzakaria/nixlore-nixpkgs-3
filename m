From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 03 Dec 2014 21:49:56 +0000
Message-ID: <3661.c65497365@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-65497365
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Right, I think trying to do a standard merge at this point would be just too big of a chunk to chew on. I'll see about getting the first simple patch to you within the next few days, and then we can start getting this work transported over to master.   Some of what we've done is quite complex and specific to Darwin, but there are a lot of parts which are simply about generalizing the way compilers are referred to.
