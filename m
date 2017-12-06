From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Wed, 06 Dec 2017 20:22:05 +0000
Message-ID: <25178.c349762799@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-349762799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: it doesn't work because the wrapper is hardcoded to `ld-linux-x86-64.so.2` on x86_64-linux whereas musl uses a different name.
