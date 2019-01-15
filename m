From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6, llvm_7: build all default targets
Date: Tue, 15 Jan 2019 01:51:39 +0000
Message-ID: <53941.c454237790@nixpkgs.nixlore.dev>
In-Reply-To: <53941@nixpkgs.nixlore.dev>
References: <53941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53941#issuecomment-454237790
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm_7 still builds on aarch64, but llvm_6 needs a backport of this fix: https://reviews.llvm.org/D50583. (This is similar to an older https://reviews.llvm.org/D28285.)
