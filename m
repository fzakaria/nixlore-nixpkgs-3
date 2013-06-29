From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsbeuter: add expression
Date: Sat, 29 Jun 2013 10:23:07 +0000
Message-ID: <655.c20227658@nixpkgs.nixlore.dev>
In-Reply-To: <655@nixpkgs.nixlore.dev>
References: <655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/655#issuecomment-20227658
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build this (on nixos) I get:

```
gcc -pthread -shared -Wl,-soname,libstfl.so.0 -o libstfl.so.0.22 -lncursesw -liconv public.o base.o parser.o dump.o style.o binding.o iconv.o widgets/wt_label.o widgets/wt_textview.o widgets/wt_box.o widgets/wt_list.o widgets/wt_table.o widgets/wt_input.o
/nix/store/46595bx2k3yjznihv898592qnzirbvgm-binutils-2.23.1/bin/ld: cannot find -liconv
collect2: ld returned 1 exit status
```

Also, why do you remove some lines from config.sh? I'd like to see a comment explaining why.
