From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Thu, 15 Feb 2018 21:30:35 +0000
Message-ID: <33374.c366067998@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#issuecomment-366067998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still causing lots of [darwin build regressions on staging](https://hydra.nixos.org/eval/1433563?filter=x86_64-darwin&compare=1433404&full=), most of which is pysqlite killing all haskell.  (When testing, beware of the new stdenv-rebuilding commit on staging.)
