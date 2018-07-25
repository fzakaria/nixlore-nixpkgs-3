From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 01:02:33 +0000
Message-ID: <44069.c407599309@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407599309
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this wouldn't fix any C++ ABI issues with GCC, but it might make cross with LLVM easier, and LLVM on/for Windows has recently seen a lot of work. I'll be sure to take a look at that your stuff!
