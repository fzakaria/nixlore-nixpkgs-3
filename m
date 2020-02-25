From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Tue, 25 Feb 2020 13:31:40 +0000
Message-ID: <78482.c590867653@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-590867653
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @basvandijk.
Not updating `llvmPackages_latest` for now is probably a good idea.

Just as a reference (in case a upgrade to llvm10 breaks a package using polly): There might be some changes to how compilation using polly will work with llvm_10 (see [45001](https://bugs.llvm.org/show_bug.cgi?id=45001) or [llvm-project#120](https://github.com/llvm/llvm-project/issues/120)). The change is currently in llvm10-rc2, but might be reverted.
