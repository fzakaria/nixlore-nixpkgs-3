From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM: fix cross compilation (llvm_6 & llvm_7)
Date: Thu, 07 Feb 2019 16:26:12 +0000
Message-ID: <52031.c461497664@nixpkgs.nixlore.dev>
In-Reply-To: <52031@nixpkgs.nixlore.dev>
References: <52031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52031#issuecomment-461497664
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke Zig, which depends on all LLVM targets being enabled. LLVM should include all default targets by default.
