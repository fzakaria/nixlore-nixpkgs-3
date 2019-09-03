From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Tue, 03 Sep 2019 15:32:06 +0000
Message-ID: <62314.c527511968@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-527511968
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It [accepts](https://github.com/ghdl/ghdl/blob/v0.36/configure#L252) versions starting with 7.0 (among others) but didn't expect our 7.1.0, though [it sounds relatively compatible](http://lists.llvm.org/pipermail/llvm-announce/2019-May/000083.html).  Still, if I patch that check, it does fail to build.
