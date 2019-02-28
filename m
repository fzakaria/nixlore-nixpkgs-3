From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm/7/compiler-rt: define CMAKE_*_COMPILER_TARGET unconditionally
Date: Thu, 28 Feb 2019 05:07:12 +0000
Message-ID: <56502.c468139431@nixpkgs.nixlore.dev>
In-Reply-To: <56502@nixpkgs.nixlore.dev>
References: <56502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56502#issuecomment-468139431
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<3 okay great.  hostPlatfrom from targetPackages, that's the part I was
missing.

Anyway better safe than sorry, and thanks for the explanation :).

On Wed, 27 Feb 2019 20:54:58 -0800, Matthew Bauer <notifications@github.com> wrote:
> Yeah, compiler-rt is a runtime library so it should be hostPlatform. We want it to be taken from targetPackages like the libc is.
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/56502#issuecomment-468137238Non-text part: text/html
