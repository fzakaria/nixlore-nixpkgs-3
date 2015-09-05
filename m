From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 13:23:28 +0000
Message-ID: <9667.c137955744@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-137955744
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone try bootstrapping on darwin to verify it fixes the problems? Just building `stdenv` should be enough, as that one is already supposed to contain our `findutils` supporting `-perm /100`.
