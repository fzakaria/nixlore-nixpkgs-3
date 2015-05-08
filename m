From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 3.6 build fails during configuration when using gcc 5.1 stdenv
Date: Fri, 08 May 2015 12:34:28 +0000
Message-ID: <7737.c100218866@nixpkgs.nixlore.dev>
In-Reply-To: <7737@nixpkgs.nixlore.dev>
References: <7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7737#issuecomment-100218866
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems really odd, there are references to the tmp dir for an llvm build (/tmp/nix-build-llvm-3.6.0.drv-0) even though you're building clang. Can you grep for nix-build-llvm-3.6.0.drv-0 in /nix/store/vbqhsp8dypi2vif4la84gn46kq2197qa-llvm-3.6.0?
