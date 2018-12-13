From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm 7: Allow for specifying an arbitrary list of backends to build
Date: Thu, 13 Dec 2018 13:43:01 +0000
Message-ID: <51930.c446972442@nixpkgs.nixlore.dev>
In-Reply-To: <51930@nixpkgs.nixlore.dev>
References: <51930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51930#issuecomment-446972442
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed cross-compilation of llvm_6 and the build != host build for llvm_7 in this branch: https://github.com/Mic92/nixpkgs/commits/cross-llvm 
you could cherry-pick/rebase the commits in question.
