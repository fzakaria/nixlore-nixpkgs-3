From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: 5.24.2 -> 5.24.3
Date: Mon, 30 Oct 2017 20:59:40 +0000
Message-ID: <30965.c340582663@nixpkgs.nixlore.dev>
In-Reply-To: <30965@nixpkgs.nixlore.dev>
References: <30965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30965#issuecomment-340582663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did the binutils segfault look like this?
```
stabs.c: In function '_bfd_link_section_stabs':
stabs.c:502:1: internal compiler error: Segmentation fault
 }
 ^
```
