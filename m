From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: 2.085.1 -> 2.090.0
Date: Sat, 18 Apr 2020 04:40:58 +0000
Message-ID: <78995.r395881043@nixpkgs.nixlore.dev>
In-Reply-To: <78995@nixpkgs.nixlore.dev>
References: <78995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78995#pullrequestreview-395881043
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to cause a regression for `Literate` on darwin and breaks `dmd` on NixOS

nixpkgs-review on x86_64-linux (NixOS)
```
7 package failed to build:
Literate dmd dtools dub gtkd onedrive tilix
```
nixpkgs-review on x86_64-darwin
```
1 package marked as broken and skipped:
gtkd

1 package failed to build:
Literate

3 package built:
dmd dtools dub
```
