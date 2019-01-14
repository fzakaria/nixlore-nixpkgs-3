From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Mon, 14 Jan 2019 03:09:12 +0000
Message-ID: <53000.c453893001@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-453893001
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches for `0.40` and `0.42` don't apply for me locally. 

For `0.40` I get
```
applying patch /nix/store/qpwxga9bxbh7935zkxfazrf00ch0b3nj-disable-graphviz-0.40.12.patch
patching file configure.ac
patching file libvaladoc/Makefile.am
Hunk #1 succeeded at 126 (offset -2 lines).
Hunk #2 succeeded at 152 (offset -2 lines).
Hunk #3 FAILED at 191.
Hunk #4 succeeded at 218 (offset -6 lines).
Hunk #5 succeeded at 228 (offset -6 lines).
1 out of 5 hunks FAILED -- saving rejects to file libvaladoc/Makefile.am.rej
patching file libvaladoc/html/basicdoclet.vala
Hunk #3 succeeded at 1031 (offset -1 lines).
Hunk #4 succeeded at 1051 (offset -1 lines).
patching file libvaladoc/html/htmlmarkupwriter.vala
builder for '/nix/store/fzz0gyiy93fpx2ygxljrli824dx2q9gj-vala-0.40.11.drv' failed with exit code 1
```

and for `0.42`
```
patching sources
applying patch /nix/store/fdpwlhbq7fwphz450rak888hs09zwqn5-disable-graphviz-0.42.4.patch
patching file configure.ac
patching file libvaladoc/Makefile.am
Hunk #1 succeeded at 126 (offset -2 lines).
Hunk #2 succeeded at 152 (offset -2 lines).
Hunk #3 FAILED at 191.
Hunk #4 succeeded at 218 (offset -6 lines).
Hunk #5 succeeded at 228 (offset -6 lines).
1 out of 5 hunks FAILED -- saving rejects to file libvaladoc/Makefile.am.rej
patching file libvaladoc/html/basicdoclet.vala
Hunk #3 succeeded at 1031 (offset -1 lines).
Hunk #4 succeeded at 1051 (offset -1 lines).
patching file libvaladoc/html/htmlmarkupwriter.vala
builder for '/nix/store/cg0zf21bslzqjyg0413byyyf2s8glxvj-vala-0.42.3.drv' failed with exit code 1
```
