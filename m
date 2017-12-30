From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Sat, 30 Dec 2017 12:19:19 +0000
Message-ID: <33127.c354543311@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354543311
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution of using llvm-config --cmakedir instead seems clean and I'd expect LDC folks consider it an improvement as long they don't need LLVM that's too old. Even so it probably makes sense to 'try' it first anyway to accommodate custom paths (LLVM_INSTALL_PACKAGE_DIR)).

LDC supports LLVM 3.7 and up afaik so I guess that's not a viable solution.
But let's try to get the LDC people on board.

cc @kinke @klickverbot
