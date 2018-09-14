From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Fri, 14 Sep 2018 11:55:00 +0000
Message-ID: <45950.c421335718@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421335718
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, any idea how to avoid this, I'm guessing an output can refer to itself, but not to another output that refers back to it?
```
cycle detected in the references of '/nix/store/lbzqfdj8rq9dm62867fxwycjaxv4sk4s-glib-2.58.0-dev' from '/nix/store/rsrqz77vghpgykzmf17jg95fgh1qxxlv-glib-2.58.0'
```
