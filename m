From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_34.llvm: fix output of llvm-config
Date: Tue, 23 May 2017 16:39:24 +0000
Message-ID: <26024.c303460842@nixpkgs.nixlore.dev>
In-Reply-To: <26024@nixpkgs.nixlore.dev>
References: <26024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26024#issuecomment-303460842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... but it's actually OK with `llvm_4`.  I assume there was a bug upstream, as we seem to have changed nothing relevant since 3.9 &ndash; in particular that llvm-config patch of mine remained exactly the same.
