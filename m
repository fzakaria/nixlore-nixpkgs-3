From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: patch configure after the autoreconf phase, not before it
Date: Thu, 13 Feb 2020 12:11:50 +0000
Message-ID: <80006.c585726117@nixpkgs.nixlore.dev>
In-Reply-To: <80006@nixpkgs.nixlore.dev>
References: <80006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80006#issuecomment-585726117
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well the autoreconfHook is certainly at odds with the postPatch:

https://github.com/basvandijk/nixpkgs/blob/51c57c560fcec564136035182e6677ed210a610d/pkgs/tools/misc/expect/default.nix#L17

Can the stty fixup be changed to modify configure.ac or perhaps by setting a variable?
