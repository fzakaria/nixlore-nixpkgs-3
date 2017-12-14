From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails compiling clang/llvm
Date: Thu, 14 Dec 2017 14:38:41 +0000
Message-ID: <32656.c351728681@nixpkgs.nixlore.dev>
In-Reply-To: <32656@nixpkgs.nixlore.dev>
References: <32656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32656#issuecomment-351728681
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err, if you're building in the sandbox ... why does your locale matter?

There have been some fixes re:python3 upstream but since we build with python2 I'm not sure they'd help.  But maybe :).

Also 5.0.1 should be released soon, might want to try that (think -rc3 is latest).

If you have ideas how I might reproduce it, would be interested in sorting this out :).
