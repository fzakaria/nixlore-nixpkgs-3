From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_34.llvm: fix output of llvm-config
Date: Tue, 23 May 2017 16:46:07 +0000
Message-ID: <26024.c303462613@nixpkgs.nixlore.dev>
In-Reply-To: <26024@nixpkgs.nixlore.dev>
References: <26024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26024#issuecomment-303462613
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, fixed between 3.9 and 4: https://reviews.llvm.org/D27393

Hopefully we can just apply that to 3.9?
