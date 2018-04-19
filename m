From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling LLVM fails because llvm-tblgen must be run.
Date: Thu, 19 Apr 2018 22:47:18 +0000
Message-ID: <39170.c382903627@nixpkgs.nixlore.dev>
In-Reply-To: <39170@nixpkgs.nixlore.dev>
References: <39170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39170#issuecomment-382903627
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, yes this is a pain. cc @Ericson2314 @bgamari etc.

I'll check back later but for now consider searching the PR/issue history-- this has been discussed and a few workarounds of varying quality have been proposed along the way.

Maybe this will be the final motivation to polish one of those efforts and merge it! :)

One example, IIRC, can be found in some of the earlier "versions"  of my big musl PR.  LMK if you have questions or can't find what I mean.  Hopefully I'm remembering correctly :D.

https://github.com/NixOS/nixpkgs/pull/34645
