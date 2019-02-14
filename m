From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhance separate-debug-info.sh to be compatible compatible with clang
Date: Thu, 14 Feb 2019 16:47:32 +0000
Message-ID: <22840.c463700913@nixpkgs.nixlore.dev>
In-Reply-To: <22840@nixpkgs.nixlore.dev>
References: <22840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22840#issuecomment-463700913
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Clang/Linux already works with separateDebugInfo. The main issue is getting it to work with MachO symbols. I have a wip branch to get this here:

https://github.com/matthewbauer/nixpkgs/commits/macho
