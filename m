From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM 4.0 rc2
Date: Sun, 19 Feb 2017 20:05:58 +0000
Message-ID: <22970.c280944615@nixpkgs.nixlore.dev>
In-Reply-To: <22970@nixpkgs.nixlore.dev>
References: <22970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22970#issuecomment-280944615
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm.org still states release scheduled at Feb 21.  It's no kind of a promise AFAIK, but I haven't seen any indication the real release date would be far.

I see no harm in merging it as RC2, except that this is a bit confusing:
```
nix-repl> llvmPackages_40.llvm.name
"llvm-4.0.0"
```
(For clarity, it should be indicated in the name that it's not an actual 4.0.0 release.)
