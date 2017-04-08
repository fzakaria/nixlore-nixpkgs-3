From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge LLVM 4.0 Darwin stdenv
Date: Sat, 08 Apr 2017 20:41:26 +0000
Message-ID: <24294.c292744249@nixpkgs.nixlore.dev>
In-Reply-To: <24294@nixpkgs.nixlore.dev>
References: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-292744249
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat it should be pretty harmless on other platforms too, and I don't think Nix causes many rebuilds, right? The patch just makes it conform more strictly to C++ rules (which LLVM 4 now cares about)
