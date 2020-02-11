From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: mcpp-2.7.2: 1 advisory
Date: Tue, 11 Feb 2020 10:55:21 +0000
Message-ID: <68571.c584578967@nixpkgs.nixlore.dev>
In-Reply-To: <68571@nixpkgs.nixlore.dev>
References: <68571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68571#issuecomment-584578967
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware.  Clang needs >100 MB of libLLVM and libclang-cpp.  I had hopes for GCC's `bin/cpp`, but inside the binary it hard-codes paths to glibc headers and even to gcc's lib dir &ndash; I'm not sure why, but it probably won't be easy to fix.
