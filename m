From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Tue, 22 Oct 2019 22:38:50 +0000
Message-ID: <71476.c545185986@nixpkgs.nixlore.dev>
In-Reply-To: <71476@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#issuecomment-545185986
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason undmg crashes:
```
unpacking sources
unpacking source archive /nix/store/1jg2vljjzkykw5hil40idqrsfn8i3315-m_mkl_2019.5.281.dmg
/nix/store/x27s6d91scidhvg72hrx94dgwin7fx4a-undmg-1.0.3/nix-support/setup-hook: line 2: 74066 Segmentation fault: 11  undmg < "$curSrc"
do not know how to unpack source archive /nix/store/1jg2vljjzkykw5hil40idqrsfn8i3315-m_mkl_2019.5.281.dmg
builder for '/nix/store/69q9n44kspyakljxxjmb13yxp56nzkzz-mkl-2019.5.281.drv' failed with exit code 1
error: build of '/nix/store/69q9n44kspyakljxxjmb13yxp56nzkzz-mkl-2019.5.281.drv' failed
```
At the same time, building `mkl` from the parent commit works.
