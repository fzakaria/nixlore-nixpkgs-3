From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Wed, 17 Aug 2016 22:07:56 +0000
Message-ID: <17789.c240564354@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-240564354
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `c-index-test`, looks like LLVM_INSTALL_TOOLCHAIN_ONLY might be the way to go (and if naming is any guide, relevant to bootstrap purposes too).

Maybe that'll remove a number of these references?
