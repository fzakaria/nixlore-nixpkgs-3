From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sun, 16 Feb 2020 12:18:41 +0000
Message-ID: <78482.c586699835@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-586699835
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ ls -l /nix/store/jpm7zyqffsvijm4dp77659vjlk46yfw0-llvm-10.0.0rc2-lib/lib/
total 78132
lrwxr-xr-x 1 root wheel       13 Jan  1  1970 libLLVM-10.0.0.dylib ->
libLLVM.dylib
lrwxr-xr-x 1 root wheel       13 Jan  1  1970 libLLVM-10.dylib -> libLLVM.dylib
-r-xr-xr-x 1 root wheel 80006820 Jan  1  1970 libLLVM.dylib

On 2/16/20, Holger Wünsche <notifications@github.com> wrote:
> @ggreif You have to look in the llvm-10.0.0rc2-lib output (not sure what the
> best way to find it is, I just search in /nix/store/), since libLLVM-* gets
> moved there.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-586697689
