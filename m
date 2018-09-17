From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 13:35:29 +0000
Message-ID: <46768.c422018580@nixpkgs.nixlore.dev>
In-Reply-To: <46768@nixpkgs.nixlore.dev>
References: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768#issuecomment-422018580
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/llvm-mirror/llvm/blob/release_70/tools/dsymutil/LLVMBuild.txt#L20 so when we get 7 in, we can start bundling a fully real `dsymutil` in the stdenv.
