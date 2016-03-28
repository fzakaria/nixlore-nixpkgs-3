From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Mon, 28 Mar 2016 11:53:56 +0000
Message-ID: <11367.c202353934@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-202353934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can some of you try to reproduce the problem with llvm-3.8? I pushed addition of that today. You can override as before, only requiring the rebuild of llvm and mesa drivers, nothing else (and llvm should be in binary caches soon).
