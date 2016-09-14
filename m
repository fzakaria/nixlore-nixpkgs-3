From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Wed, 14 Sep 2016 22:04:49 +0000
Message-ID: <18566.c247170678@nixpkgs.nixlore.dev>
In-Reply-To: <18566@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#issuecomment-247170678
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using platforms is correct. Though, I've added a comment on how to build package on x86_64 linux.

You're correct -- Travis builds are false negatives. Unfortunately, it generates many false positives for nixpkgs, so that's not a stopper.
