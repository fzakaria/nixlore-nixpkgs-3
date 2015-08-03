From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 14.12 bootstrapping problems when using nix-1.9
Date: Mon, 03 Aug 2015 23:10:50 +0000
Message-ID: <9105.c127428621@nixpkgs.nixlore.dev>
In-Reply-To: <9105@nixpkgs.nixlore.dev>
References: <9105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9105#issuecomment-127428621
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not switch to release-14.12 too, but because MesaLib 10.2.9  is missing from ftp.freedesktop.org:

```
building path(s) ‘/nix/store/hx3xsi2z51w21hpdsy6mm0f07xd32l0s-MesaLib-10.2.9.tar.bz2’

trying ftp://ftp.freedesktop.org/pub/mesa/10.2.9/MesaLib-10.2.9.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
curl: (9) Server denied you to change to the given directory
error: cannot download MesaLib-10.2.9.tar.bz2 from any mirror
builder for ‘/nix/store/qp0px1v204x4ig5w4i07n1sbqwn8pv4x-MesaLib-10.2.9.tar.bz2.drv’ failed with exit code 1
```
