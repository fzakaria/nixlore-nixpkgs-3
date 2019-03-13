From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use llvmPackages_7 explicitly for ccls
Date: Wed, 13 Mar 2019 11:25:59 +0000
Message-ID: <57565.c472383793@nixpkgs.nixlore.dev>
In-Reply-To: <57565@nixpkgs.nixlore.dev>
References: <57565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57565#issuecomment-472383793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of interest, what does
```
$ nix eval '(with import <nixpkgs> {}; llvmPackages_latest.llvm.name)'
```
return on your machine?
