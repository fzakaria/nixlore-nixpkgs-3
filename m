From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Mon, 10 Aug 2020 21:01:01 +0000
Message-ID: <29661.c671587370@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-671587370
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried different gcc versions, and different clang version to compile this llvm... no success, always the same kind of error messages.

@veprbl I found a message pointing in a direction similar as you suggest: https://lists.llvm.org/pipermail/llvm-dev/2017-July/115213.html , claiming that the Clang and Llvm versions may be incompatible.

Maybe I should ask directly the guys from the original Root and Cling project.
