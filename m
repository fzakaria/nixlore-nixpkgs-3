From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Tue, 08 Mar 2022 16:00:47 +0000
Message-ID: <76486.c1061936088@nixpkgs.nixlore.dev>
In-Reply-To: <76486@nixpkgs.nixlore.dev>
References: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486#issuecomment-1061936088
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've stumbled into a variation of this problem where I have a shell made with, `mkShell.override { stdenv = pkgs.clang11Stdenv; }`. I'm not sure what the best way to list `clang-tools` before `clang` is in such a case.
