From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Fri, 29 Dec 2017 23:24:48 +0000
Message-ID: <33127.c354512191@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354512191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People typically don't "install LLVM" but use packages utilizing libLLVM.so.  The (in)ability of `nix-env` to choose which outputs are added into the environment is a separate issue.
