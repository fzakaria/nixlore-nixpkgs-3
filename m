From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc wrapper has undeclared runtime dependency on coreutils in PATH
Date: Sat, 20 Feb 2016 07:44:48 +0000
Message-ID: <11307.c186537973@nixpkgs.nixlore.dev>
In-Reply-To: <11307@nixpkgs.nixlore.dev>
References: <11307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11307#issuecomment-186537973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed recently during https://github.com/NixOS/nixpkgs/pull/11798. Now it works well to run e.g. `env PATH= ./result/bin/gcc hello.c`
