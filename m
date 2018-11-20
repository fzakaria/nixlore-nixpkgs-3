From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Tue, 20 Nov 2018 20:37:28 +0000
Message-ID: <50715.c440420995@nixpkgs.nixlore.dev>
In-Reply-To: <50715@nixpkgs.nixlore.dev>
References: <50715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50715#issuecomment-440420995
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ***
> *** Version 1.5.1 ***
> ***
> 
> Kim Woelders (13):
>       Fix build without HAVE_X11_SHM_FD (T6752)
>       XPM loader: Fix potential use of uninitialized value (T6746)
>       BMP loader: Fix infinite loop with invalid bmp images (T6749)
>       PNM loader: Simplify (fixing ASCII format parsing issues T6751)
>       BMP loader: Fix warnings found with -O3
>       Maximum image dimension should be 32767, not 32766
>       PNG loader: Correct various error handling cases
>       Add missing const to imlib_apply_filter() script argument
>       Warning fixes in imlib2_... programs
>       imlib2_view: Limit window dimensions to 32767
>       grab.c: Fix gcc8 warning
>       imlib2_conv.c: Fix gcc8 warning
>       1.5.1.
